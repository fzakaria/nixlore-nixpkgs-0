From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Tue, 09 Sep 2025 08:42:20 +0000
Message-ID: <441410.patch.fe4da8965775@nixpkgs.nixlore.dev>
In-Reply-To: <441410@nixpkgs.nixlore.dev>
References: <441410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410/commits/fe4da89657751a459671968db067084f54171f13
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow users to specify more than one network block of the same SSID.
In addition, allow the specification of its BSSID to better distinguish
these network blocks.
---
 .../services/networking/wpa_supplicant.nix    | 344 ++++++++++--------
 1 file changed, 186 insertions(+), 158 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 88eaffdc1ee1..8564295551a5 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -37,7 +37,9 @@ let
   mkWPA2Fallback = opts: opts // { authProtocols = subtractLists wpa3Protocols opts.authProtocols; };
 
   # Networks attrset as a list
-  networkList = mapAttrsToList (ssid: opts: opts // { inherit ssid; }) cfg.networks;
+  # We use the ssid from the options, which defaults to the ssid but can be overridden.
+  # The ssid in attrNames is hence unused here.
+  networkList = attrValues cfg.networks;
 
   # List of all networks (normal + generated fallbacks)
   allNetworks =
@@ -89,6 +91,7 @@ let
             "key_mgmt=NONE"
         )
       ]
+      ++ optional (opts.bssid != null) "bssid=${opts.bssid}"
       ++ optional opts.hidden "scan_ssid=1"
       ++ optional (pskString != null) "psk=${pskString}"
       ++ optionals (opts.auth != null) (filter (x: x != "") (splitString "\n" opts.auth))
@@ -280,170 +283,195 @@ in
 
       networks = mkOption {
         type = types.attrsOf (
-          types.submodule {
-            options = {
-              psk = mkOption {
-                type = types.nullOr (types.strMatching "[[:print:]]{8,63}");
-                default = null;
-                description = ''
-                  The network's pre-shared key in plaintext defaulting
-                  to being a network without any authentication.
-
-                  ::: {.warning}
-                  Be aware that this will be written to the Nix store
-                  in plaintext! Use {var}`pskRaw` with an external
-                  reference to keep it safe.
-                  :::
-
-                  ::: {.note}
-                  Mutually exclusive with {var}`pskRaw`.
-                  :::
-                '';
-              };
-
-              pskRaw = mkOption {
-                type = types.nullOr (types.strMatching "([[:xdigit:]]{64})|(ext:[^=]+)");
-                default = null;
-                example = "ext:name_of_the_secret_here";
-                description = ''
-                  Either the raw pre-shared key in hexadecimal format
-                  or the name of the secret (as defined inside
-                  [](#opt-networking.wireless.secretsFile) and prefixed
-                  with `ext:`) containing the network pre-shared key.
-
-                  ::: {.warning}
-                  Be aware that this will be written to the Nix store
-                  in plaintext! Always use an external reference.
-                  :::
-
-                  ::: {.note}
-                  The external secret can be either the plaintext
-                  passphrase or the raw pre-shared key.
-                  :::
-
-                  ::: {.note}
-                  Mutually exclusive with {var}`psk` and {var}`auth`.
-                  :::
-                '';
-              };
-
-              authProtocols = mkOption {
-                default = [
-                  # WPA2 and WPA3
-                  "WPA-PSK"
-                  "WPA-EAP"
-                  "SAE"
-                  # 802.11r variants of the above
-                  "FT-PSK"
-                  "FT-EAP"
-                  "FT-SAE"
-                ];
-                # The list can be obtained by running this command
-                # awk '
-                #   /^# key_mgmt: /{ run=1 }
-                #   /^#$/{ run=0 }
-                #   /^# [A-Z0-9-]{2,}/{ if(run){printf("\"%s\"\n", $2)} }
-                # ' /run/current-system/sw/share/doc/wpa_supplicant/wpa_supplicant.conf.example
-                type = types.listOf (
-                  types.enum [
+          types.submodule (
+            { name, ... }:
+            {
+              options = {
+                ssid = mkOption {
+                  type = types.str;
+                  default = name;
+                  description = ''
+                    You could use this field to override the network's ssid.
+                    This can be useful to, for example, specify two networks
+                    that share the same SSID but not the same password.
+                    Specifying the BSSID of the network can make two entries of
+                    the same SSID show up as different ones in wpa_cli.
+                  '';
+                };
+
+                bssid = mkOption {
+                  type = types.nullOr types.str;
+                  default = null;
+                  example = "02:00:00:00:00:01";
+                  description = ''
+                    If set, this network block is used only when associating with
+                    the AP using the configured BSSID.
+                  '';
+                };
+
+                psk = mkOption {
+                  type = types.nullOr (types.strMatching "[[:print:]]{8,63}");
+                  default = null;
+                  description = ''
+                    The network's pre-shared key in plaintext defaulting
+                    to being a network without any authentication.
+
+                    ::: {.warning}
+                    Be aware that this will be written to the Nix store
+                    in plaintext! Use {var}`pskRaw` with an external
+                    reference to keep it safe.
+                    :::
+
+                    ::: {.note}
+                    Mutually exclusive with {var}`pskRaw`.
+                    :::
+                  '';
+                };
+
+                pskRaw = mkOption {
+                  type = types.nullOr (types.strMatching "([[:xdigit:]]{64})|(ext:[^=]+)");
+                  default = null;
+                  example = "ext:name_of_the_secret_here";
+                  description = ''
+                    Either the raw pre-shared key in hexadecimal format
+                    or the name of the secret (as defined inside
+                    [](#opt-networking.wireless.secretsFile) and prefixed
+                    with `ext:`) containing the network pre-shared key.
+
+                    ::: {.warning}
+                    Be aware that this will be written to the Nix store
+                    in plaintext! Always use an external reference.
+                    :::
+
+                    ::: {.note}
+                    The external secret can be either the plaintext
+                    passphrase or the raw pre-shared key.
+                    :::
+
+                    ::: {.note}
+                    Mutually exclusive with {var}`psk` and {var}`auth`.
+                    :::
+                  '';
+                };
+
+                authProtocols = mkOption {
+                  default = [
+                    # WPA2 and WPA3
                     "WPA-PSK"
                     "WPA-EAP"
-                    "IEEE8021X"
-                    "NONE"
-                    "WPA-NONE"
+                    "SAE"
+                    # 802.11r variants of the above
                     "FT-PSK"
                     "FT-EAP"
-                    "FT-EAP-SHA384"
-                    "WPA-PSK-SHA256"
-                    "WPA-EAP-SHA256"
-                    "SAE"
                     "FT-SAE"
-                    "WPA-EAP-SUITE-B"
-                    "WPA-EAP-SUITE-B-192"
-                    "OSEN"
-                    "FILS-SHA256"
-                    "FILS-SHA384"
-                    "FT-FILS-SHA256"
-                    "FT-FILS-SHA384"
-                    "OWE"
-                    "DPP"
-                  ]
-                );
-                description = ''
-                  The list of authentication protocols accepted by this network.
-                  This corresponds to the `key_mgmt` option in wpa_supplicant.
-                '';
-              };
-
-              auth = mkOption {
-                type = types.nullOr types.str;
-                default = null;
-                example = ''
-                  eap=PEAP
-                  identity="user@example.com"
-                  password=ext:example_password
-                '';
-                description = ''
-                  Use this option to configure advanced authentication methods
-                  like EAP. See {manpage}`wpa_supplicant.conf(5)` for example
-                  configurations.
-
-                  ::: {.warning}
-                  Be aware that this will be written to the Nix store
-                  in plaintext! Use an external reference like
-                  `ext:secretname` for secrets.
-                  :::
-
-                  ::: {.note}
-                  Mutually exclusive with {var}`psk` and {var}`pskRaw`.
-                  :::
-                '';
-              };
-
-              hidden = mkOption {
-                type = types.bool;
-                default = false;
-                description = ''
-                  Set this to `true` if the SSID of the network is hidden.
-                '';
-                example = literalExpression ''
-                  { echelon = {
-                      hidden = true;
-                      psk = "abcdefgh";
-                    };
-                  }
-                '';
-              };
-
-              priority = mkOption {
-                type = types.nullOr types.int;
-                default = null;
-                description = ''
-                  By default, all networks will get same priority group (0). If
-                  some of the networks are more desirable, this field can be used
-                  to change the order in which wpa_supplicant goes through the
-                  networks when selecting a BSS. The priority groups will be
-                  iterated in decreasing priority (i.e., the larger the priority
-                  value, the sooner the network is matched against the scan
-                  results). Within each priority group, networks will be selected
-                  based on security policy, signal strength, etc.
-                '';
-              };
+                  ];
+                  # The list can be obtained by running this command
+                  # awk '
+                  #   /^# key_mgmt: /{ run=1 }
+                  #   /^#$/{ run=0 }
+                  #   /^# [A-Z0-9-]{2,}/{ if(run){printf("\"%s\"\n", $2)} }
+                  # ' /run/current-system/sw/share/doc/wpa_supplicant/wpa_supplicant.conf.example
+                  type = types.listOf (
+                    types.enum [
+                      "WPA-PSK"
+                      "WPA-EAP"
+                      "IEEE8021X"
+                      "NONE"
+                      "WPA-NONE"
+                      "FT-PSK"
+                      "FT-EAP"
+                      "FT-EAP-SHA384"
+                      "WPA-PSK-SHA256"
+                      "WPA-EAP-SHA256"
+                      "SAE"
+                      "FT-SAE"
+                      "WPA-EAP-SUITE-B"
+                      "WPA-EAP-SUITE-B-192"
+                      "OSEN"
+                      "FILS-SHA256"
+                      "FILS-SHA384"
+                      "FT-FILS-SHA256"
+                      "FT-FILS-SHA384"
+                      "OWE"
+                      "DPP"
+                    ]
+                  );
+                  description = ''
+                    The list of authentication protocols accepted by this network.
+                    This corresponds to the `key_mgmt` option in wpa_supplicant.
+                  '';
+                };
+
+                auth = mkOption {
+                  type = types.nullOr types.str;
+                  default = null;
+                  example = ''
+                    eap=PEAP
+                    identity="user@example.com"
+                    password=ext:example_password
+                  '';
+                  description = ''
+                    Use this option to configure advanced authentication methods
+                    like EAP. See {manpage}`wpa_supplicant.conf(5)` for example
+                    configurations.
+
+                    ::: {.warning}
+                    Be aware that this will be written to the Nix store
+                    in plaintext! Use an external reference like
+                    `ext:secretname` for secrets.
+                    :::
+
+                    ::: {.note}
+                    Mutually exclusive with {var}`psk` and {var}`pskRaw`.
+                    :::
+                  '';
+                };
+
+                hidden = mkOption {
+                  type = types.bool;
+                  default = false;
+                  description = ''
+                    Set this to `true` if the SSID of the network is hidden.
+                  '';
+                  example = literalExpression ''
+                    { echelon = {
+                        hidden = true;
+                        psk = "abcdefgh";
+                      };
+                    }
+                  '';
+                };
+
+                priority = mkOption {
+                  type = types.nullOr types.int;
+                  default = null;
+                  description = ''
+                    By default, all networks will get same priority group (0). If
+                    some of the networks are more desirable, this field can be used
+                    to change the order in which wpa_supplicant goes through the
+                    networks when selecting a BSS. The priority groups will be
+                    iterated in decreasing priority (i.e., the larger the priority
+                    value, the sooner the network is matched against the scan
+                    results). Within each priority group, networks will be selected
+                    based on security policy, signal strength, etc.
+                  '';
+                };
+
+                extraConfig = mkOption {
+                  type = types.str;
+                  default = "";
+                  example = ''
+                    bssid_blacklist=02:11:22:33:44:55 02:22:aa:44:55:66
+                  '';
+                  description = ''
+                    Extra configuration lines appended to the network block.
+                    See {manpage}`wpa_supplicant.conf(5)` for available options.
+                  '';
+                };
 
-              extraConfig = mkOption {
-                type = types.str;
-                default = "";
-                example = ''
-                  bssid_blacklist=02:11:22:33:44:55 02:22:aa:44:55:66
-                '';
-                description = ''
-                  Extra configuration lines appended to the network block.
-                  See {manpage}`wpa_supplicant.conf(5)` for available options.
-                '';
               };
-
-            };
-          }
+            }
+          )
         );
         description = ''
           The network definitions to automatically connect to when
