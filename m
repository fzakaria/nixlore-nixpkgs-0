From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixos/network-interfaces: optionalAttrs for mstpd and vswitch
Date: Tue, 07 Apr 2026 19:24:14 +0000
Message-ID: <507695.patch.4b879a70bd6f@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/4b879a70bd6fba9b95495882db261fb39ef7d2c1
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

network-interfaces.nix sets services.mstpd.enable and
virtualisation.vswitch.enable, defined in their respective modules.
---
 nixos/modules/tasks/network-interfaces.nix | 558 +++++++++++----------
 1 file changed, 281 insertions(+), 277 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 06b38deff6b6..e7c64b728d39 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1721,295 +1721,299 @@ in
 
   meta.maintainers = with lib.maintainers; [ rnhmjoj ];
 
-  config = {
-
-    warnings =
-      (concatMap (i: i.warnings) interfaces)
-      ++ (lib.optional (config.systemd.network.enable && cfg.useDHCP && !cfg.useNetworkd) ''
-        The combination of `systemd.network.enable = true`, `networking.useDHCP = true` and `networking.useNetworkd = false` can cause both networkd and dhcpcd to manage the same interfaces. This can lead to loss of networking. It is recommended you choose only one of networkd (by also enabling `networking.useNetworkd`) or scripting (by disabling `systemd.network.enable`)
-      '');
-
-    assertions =
-      (forEach interfaces (i: {
-        # With the linux kernel, interface name length is limited by IFNAMSIZ
-        # to 16 bytes, including the trailing null byte.
-        # See include/linux/if.h in the kernel sources
-        assertion = stringLength i.name < 16;
-        message = ''
-          The name of networking.interfaces."${i.name}" is too long, it needs to be less than 16 characters.
-        '';
-      }))
-      ++ (forEach slaveIfs (i: {
-        assertion = i.ipv4.addresses == [ ] && i.ipv6.addresses == [ ];
-        message = ''
-          The networking.interfaces."${i.name}" must not have any defined ips when it is a slave.
-        '';
-      }))
-      ++ (forEach interfaces (i: {
-        assertion = i.tempAddress != "disabled" -> cfg.enableIPv6;
-        message = ''
-          Temporary addresses are only needed when IPv6 is enabled.
-        '';
-      }))
-      ++ (forEach interfaces (i: {
-        assertion = (i.virtual && i.virtualType == "tun") -> i.macAddress == null;
-        message = ''
-          Setting a MAC Address for tun device ${i.name} isn't supported.
-        '';
-      }))
-      ++ [
-        {
-          assertion = cfg.hostId == null || (stringLength cfg.hostId == 8 && isHexString cfg.hostId);
-          message = "Invalid value given to the networking.hostId option.";
-        }
-      ];
+  config = lib.mkMerge [
+    {
 
-    boot.kernelModules =
-      [ ]
-      ++ optional hasVirtuals "tun"
-      ++ optional hasSits "sit"
-      ++ optional hasGres "gre"
-      ++ optional hasBonds "bonding"
-      ++ optional hasFous "fou";
-
-    boot.extraModprobeConfig =
-      # This setting is intentional as it prevents default bond devices
-      # from being created.
-      optionalString hasBonds "options bonding max_bonds=0";
-
-    boot.kernel.sysctl = {
-      # Only set when proxyARP needs it; never write =0 (the kernel default),
-      # which would race with systemd-networkd's IPv4Forwarding= on switch.
-      "net.ipv4.conf.all.forwarding" = mkIf (any (i: i.proxyARP) interfaces) (mkDefault true);
-      "net.ipv6.conf.all.disable_ipv6" = mkDefault (!cfg.enableIPv6);
-      "net.ipv6.conf.default.disable_ipv6" = mkDefault (!cfg.enableIPv6);
-      # allow all users to do ICMP echo requests (ping)
-      "net.ipv4.ping_group_range" = mkDefault "0 2147483647";
-      # networkmanager falls back to "/proc/sys/net/ipv6/conf/default/use_tempaddr"
-      "net.ipv6.conf.default.use_tempaddr" = tempaddrValues.${cfg.tempAddresses}.sysctl;
-    }
-    // listToAttrs (
-      forEach interfaces (
-        i: nameValuePair "net.ipv4.conf.${replaceStrings [ "." ] [ "/" ] i.name}.proxy_arp" i.proxyARP
-      )
-    )
-    // listToAttrs (
-      forEach interfaces (
-        i:
-        let
-          opt = i.tempAddress;
-          val = tempaddrValues.${opt}.sysctl;
-        in
-        nameValuePair "net.ipv6.conf.${replaceStrings [ "." ] [ "/" ] i.name}.use_tempaddr" val
-      )
-    );
+      warnings =
+        (concatMap (i: i.warnings) interfaces)
+        ++ (lib.optional (config.systemd.network.enable && cfg.useDHCP && !cfg.useNetworkd) ''
+          The combination of `systemd.network.enable = true`, `networking.useDHCP = true` and `networking.useNetworkd = false` can cause both networkd and dhcpcd to manage the same interfaces. This can lead to loss of networking. It is recommended you choose only one of networkd (by also enabling `networking.useNetworkd`) or scripting (by disabling `systemd.network.enable`)
+        '');
+
+      assertions =
+        (forEach interfaces (i: {
+          # With the linux kernel, interface name length is limited by IFNAMSIZ
+          # to 16 bytes, including the trailing null byte.
+          # See include/linux/if.h in the kernel sources
+          assertion = stringLength i.name < 16;
+          message = ''
+            The name of networking.interfaces."${i.name}" is too long, it needs to be less than 16 characters.
+          '';
+        }))
+        ++ (forEach slaveIfs (i: {
+          assertion = i.ipv4.addresses == [ ] && i.ipv6.addresses == [ ];
+          message = ''
+            The networking.interfaces."${i.name}" must not have any defined ips when it is a slave.
+          '';
+        }))
+        ++ (forEach interfaces (i: {
+          assertion = i.tempAddress != "disabled" -> cfg.enableIPv6;
+          message = ''
+            Temporary addresses are only needed when IPv6 is enabled.
+          '';
+        }))
+        ++ (forEach interfaces (i: {
+          assertion = (i.virtual && i.virtualType == "tun") -> i.macAddress == null;
+          message = ''
+            Setting a MAC Address for tun device ${i.name} isn't supported.
+          '';
+        }))
+        ++ [
+          {
+            assertion = cfg.hostId == null || (stringLength cfg.hostId == 8 && isHexString cfg.hostId);
+            message = "Invalid value given to the networking.hostId option.";
+          }
+        ];
 
-    environment.etc.hostid = mkIf (cfg.hostId != null) { source = hostidFile; };
-    boot.initrd.systemd.contents."/etc/hostid" = mkIf (cfg.hostId != null) { source = hostidFile; };
+      boot.kernelModules =
+        [ ]
+        ++ optional hasVirtuals "tun"
+        ++ optional hasSits "sit"
+        ++ optional hasGres "gre"
+        ++ optional hasBonds "bonding"
+        ++ optional hasFous "fou";
+
+      boot.extraModprobeConfig =
+        # This setting is intentional as it prevents default bond devices
+        # from being created.
+        optionalString hasBonds "options bonding max_bonds=0";
+
+      boot.kernel.sysctl = {
+        # Only set when proxyARP needs it; never write =0 (the kernel default),
+        # which would race with systemd-networkd's IPv4Forwarding= on switch.
+        "net.ipv4.conf.all.forwarding" = mkIf (any (i: i.proxyARP) interfaces) (mkDefault true);
+        "net.ipv6.conf.all.disable_ipv6" = mkDefault (!cfg.enableIPv6);
+        "net.ipv6.conf.default.disable_ipv6" = mkDefault (!cfg.enableIPv6);
+        # allow all users to do ICMP echo requests (ping)
+        "net.ipv4.ping_group_range" = mkDefault "0 2147483647";
+        # networkmanager falls back to "/proc/sys/net/ipv6/conf/default/use_tempaddr"
+        "net.ipv6.conf.default.use_tempaddr" = tempaddrValues.${cfg.tempAddresses}.sysctl;
+      }
+      // listToAttrs (
+        forEach interfaces (
+          i: nameValuePair "net.ipv4.conf.${replaceStrings [ "." ] [ "/" ] i.name}.proxy_arp" i.proxyARP
+        )
+      )
+      // listToAttrs (
+        forEach interfaces (
+          i:
+          let
+            opt = i.tempAddress;
+            val = tempaddrValues.${opt}.sysctl;
+          in
+          nameValuePair "net.ipv6.conf.${replaceStrings [ "." ] [ "/" ] i.name}.use_tempaddr" val
+        )
+      );
 
-    # static hostname configuration needed for hostnamectl and the
-    # org.freedesktop.hostname1 dbus service (both provided by systemd)
-    environment.etc.hostname = mkIf (cfg.hostName != "") {
-      text = cfg.hostName + "\n";
-    };
+      environment.etc.hostid = mkIf (cfg.hostId != null) { source = hostidFile; };
+      boot.initrd.systemd.contents."/etc/hostid" = mkIf (cfg.hostId != null) { source = hostidFile; };
 
-    environment.corePackages = [
-      pkgs.host
-      pkgs.hostname
-      pkgs.iproute2
-      pkgs.iputils # ping
-    ]
-    ++ bridgeStp;
-
-    # Wake-on-LAN configuration is shared by the scripted and networkd backends.
-    systemd.network.links = pipe interfaces [
-      (filter (i: i.wakeOnLan.enable))
-      (map (
-        i:
-        nameValuePair "40-${i.name}" {
-          matchConfig.OriginalName = i.name;
-          linkConfig.WakeOnLan = concatStringsSep " " i.wakeOnLan.policy;
-        }
-      ))
-      listToAttrs
-    ];
-
-    systemd.services = {
-      network-local-commands = {
-        enable = (cfg.localCommands != "");
-        description = "Extra networking commands.";
-        before = [ "network.target" ];
-        wantedBy = [ "network.target" ];
-        after = [ "network-pre.target" ];
-        unitConfig.ConditionCapability = "CAP_NET_ADMIN";
-        path = [ pkgs.iproute2 ];
-        serviceConfig.Type = "oneshot";
-        serviceConfig.RemainAfterExit = true;
-        script = ''
-          # Run any user-specified commands.
-          ${cfg.localCommands}
-        '';
+      # static hostname configuration needed for hostnamectl and the
+      # org.freedesktop.hostname1 dbus service (both provided by systemd)
+      environment.etc.hostname = mkIf (cfg.hostName != "") {
+        text = cfg.hostName + "\n";
       };
-    };
 
-    networking.localCommands = lib.mkIf config.networking.resolvconf.enable ''
-      # Set the static DNS configuration, if given.
-      ${pkgs.openresolv}/sbin/resolvconf -m 1 -a static <<EOF
-      ${optionalString (cfg.nameservers != [ ] && cfg.domain != null) ''
-        domain ${cfg.domain}
-      ''}
-      ${optionalString (cfg.search != [ ]) ("search " + concatStringsSep " " cfg.search)}
-      ${flip concatMapStrings cfg.nameservers (ns: ''
-        nameserver ${ns}
-      '')}
-      EOF
-    '';
-
-    services.mstpd = mkIf needsMstpd { enable = true; };
-
-    virtualisation.vswitch = mkIf (cfg.vswitches != { }) { enable = true; };
-
-    services.udev.packages =
-      lib.optionals (!config.systemd.network.enable) [
-        (pkgs.writeTextFile rec {
-          name = "ipv6-privacy-extensions.rules";
-          destination = "/etc/udev/rules.d/98-${name}";
-          text =
-            let
-              sysctl-value = tempaddrValues.${cfg.tempAddresses}.sysctl;
-            in
-            ''
-              # enable and prefer IPv6 privacy addresses by default
-              ACTION=="add", SUBSYSTEM=="net", RUN+="${pkgs.bash}/bin/sh -c 'echo ${sysctl-value} > /proc/sys/net/ipv6/conf/$name/use_tempaddr'"
-            '';
-        })
-        (pkgs.writeTextFile rec {
-          name = "ipv6-privacy-extensions.rules";
-          destination = "/etc/udev/rules.d/99-${name}";
-          text = concatMapStrings (
-            i:
-            let
-              opt = i.tempAddress;
-              val = tempaddrValues.${opt}.sysctl;
-              msg = tempaddrValues.${opt}.description;
-            in
-            ''
-              # override to ${msg} for ${i.name}
-              ACTION=="add", SUBSYSTEM=="net", NAME=="${i.name}", RUN+="${pkgs.procps}/bin/sysctl net.ipv6.conf.${
-                replaceStrings [ "." ] [ "/" ] i.name
-              }.use_tempaddr=${val}"
-            ''
-          ) (filter (i: i.tempAddress != cfg.tempAddresses) interfaces);
-        })
+      environment.corePackages = [
+        pkgs.host
+        pkgs.hostname
+        pkgs.iproute2
+        pkgs.iputils # ping
       ]
-      ++ lib.optional (cfg.wlanInterfaces != { }) (
-        pkgs.writeTextFile {
-          name = "99-zzz-40-wlanInterfaces.rules";
-          destination = "/etc/udev/rules.d/99-zzz-40-wlanInterfaces.rules";
-          text =
-            let
-              # Collect all interfaces that are defined for a device
-              # as device:interface key:value pairs.
-              wlanDeviceInterfaces =
-                let
-                  allDevices = unique (mapAttrsToList (_: v: v.device) cfg.wlanInterfaces);
-                  interfacesOfDevice = d: filterAttrs (_: v: v.device == d) cfg.wlanInterfaces;
-                in
-                genAttrs allDevices (d: interfacesOfDevice d);
-
-              # Convert device:interface key:value pairs into a list, and if it exists,
-              # place the interface which is named after the device at the beginning.
-              wlanListDeviceFirst =
-                device: interfaces:
-                if hasAttr device interfaces then
-                  mapAttrsToList (n: v: v // { _iName = n; }) (filterAttrs (n: _: n == device) interfaces)
-                  ++ mapAttrsToList (n: v: v // { _iName = n; }) (filterAttrs (n: _: n != device) interfaces)
-                else
-                  mapAttrsToList (n: v: v // { _iName = n; }) interfaces;
-
-              # Udev script to execute for the default WLAN interface with the persistend udev name.
-              # The script creates the required, new WLAN interfaces interfaces and configures the
-              # existing, default interface.
-              curInterfaceScript =
-                device: current: new:
-                pkgs.writeScript "udev-run-script-wlan-interfaces-${device}.sh" ''
-                  #!${pkgs.runtimeShell}
-                  # Change the wireless phy device to a predictable name.
-                  ${pkgs.iw}/bin/iw phy `${pkgs.coreutils}/bin/cat /sys/class/net/$INTERFACE/phy80211/name` set name ${device}
-
-                  # Add new WLAN interfaces
-                  ${flip concatMapStrings new (i: ''
-                    ${pkgs.iw}/bin/iw phy ${device} interface add ${i._iName} type managed
-                  '')}
-
-                  # Configure the current interface
-                  ${pkgs.iw}/bin/iw dev ${device} set type ${current.type}
-                  ${optionalString (
-                    current.type == "mesh" && current.meshID != null
-                  ) "${pkgs.iw}/bin/iw dev ${device} set meshid ${current.meshID}"}
-                  ${optionalString (
-                    current.type == "monitor" && current.flags != null
-                  ) "${pkgs.iw}/bin/iw dev ${device} set monitor ${current.flags}"}
-                  ${optionalString (
-                    current.type == "managed" && current.fourAddr != null
-                  ) "${pkgs.iw}/bin/iw dev ${device} set 4addr ${if current.fourAddr then "on" else "off"}"}
-                  ${optionalString (
-                    current.mac != null
-                  ) "${pkgs.iproute2}/bin/ip link set dev ${device} address ${current.mac}"}
-                '';
+      ++ bridgeStp;
+
+      # Wake-on-LAN configuration is shared by the scripted and networkd backends.
+      systemd.network.links = pipe interfaces [
+        (filter (i: i.wakeOnLan.enable))
+        (map (
+          i:
+          nameValuePair "40-${i.name}" {
+            matchConfig.OriginalName = i.name;
+            linkConfig.WakeOnLan = concatStringsSep " " i.wakeOnLan.policy;
+          }
+        ))
+        listToAttrs
+      ];
 
-              # Udev script to execute for a new WLAN interface. The script configures the new WLAN interface.
-              newInterfaceScript =
-                new:
-                pkgs.writeScript "udev-run-script-wlan-interfaces-${new._iName}.sh" ''
-                  #!${pkgs.runtimeShell}
-                  # Configure the new interface
-                  ${pkgs.iw}/bin/iw dev ${new._iName} set type ${new.type}
-                  ${optionalString (
-                    new.type == "mesh" && new.meshID != null
-                  ) "${pkgs.iw}/bin/iw dev ${new._iName} set meshid ${new.meshID}"}
-                  ${optionalString (
-                    new.type == "monitor" && new.flags != null
-                  ) "${pkgs.iw}/bin/iw dev ${new._iName} set monitor ${new.flags}"}
-                  ${optionalString (
-                    new.type == "managed" && new.fourAddr != null
-                  ) "${pkgs.iw}/bin/iw dev ${new._iName} set 4addr ${if new.fourAddr then "on" else "off"}"}
-                  ${optionalString (
-                    new.mac != null
-                  ) "${pkgs.iproute2}/bin/ip link set dev ${new._iName} address ${new.mac}"}
-                '';
+      systemd.services = {
+        network-local-commands = {
+          enable = (cfg.localCommands != "");
+          description = "Extra networking commands.";
+          before = [ "network.target" ];
+          wantedBy = [ "network.target" ];
+          after = [ "network-pre.target" ];
+          unitConfig.ConditionCapability = "CAP_NET_ADMIN";
+          path = [ pkgs.iproute2 ];
+          serviceConfig.Type = "oneshot";
+          serviceConfig.RemainAfterExit = true;
+          script = ''
+            # Run any user-specified commands.
+            ${cfg.localCommands}
+          '';
+        };
+      };
 
-              # Udev attributes for systemd to name the device and to create a .device target.
-              systemdAttrs =
-                n:
-                ''NAME:="${n}", ENV{ID_NET_NAME}="${n}", ENV{SYSTEMD_ALIAS}="/sys/subsystem/net/devices/${n}", TAG+="systemd"'';
-            in
-            flip (concatMapStringsSep "\n") (attrNames wlanDeviceInterfaces) (
-              device:
+      networking.localCommands = lib.mkIf config.networking.resolvconf.enable ''
+        # Set the static DNS configuration, if given.
+        ${pkgs.openresolv}/sbin/resolvconf -m 1 -a static <<EOF
+        ${optionalString (cfg.nameservers != [ ] && cfg.domain != null) ''
+          domain ${cfg.domain}
+        ''}
+        ${optionalString (cfg.search != [ ]) ("search " + concatStringsSep " " cfg.search)}
+        ${flip concatMapStrings cfg.nameservers (ns: ''
+          nameserver ${ns}
+        '')}
+        EOF
+      '';
+
+      services.udev.packages =
+        lib.optionals (!config.systemd.network.enable) [
+          (pkgs.writeTextFile rec {
+            name = "ipv6-privacy-extensions.rules";
+            destination = "/etc/udev/rules.d/98-${name}";
+            text =
               let
-                interfaces = wlanListDeviceFirst device wlanDeviceInterfaces.${device};
-                curInterface = elemAt interfaces 0;
-                newInterfaces = drop 1 interfaces;
+                sysctl-value = tempaddrValues.${cfg.tempAddresses}.sysctl;
               in
               ''
-                # It is important to have that rule first as overwriting the NAME attribute also prevents the
-                # next rules from matching.
-                ${flip (concatMapStringsSep "\n") (wlanListDeviceFirst device wlanDeviceInterfaces.${device}) (
-                  interface:
-                  ''ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", ENV{INTERFACE}=="${interface._iName}", ${systemdAttrs interface._iName}, RUN+="${newInterfaceScript interface}"''
-                )}
-
-                # Add the required, new WLAN interfaces to the default WLAN interface with the
-                # persistent, default name as assigned by udev.
-                ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", NAME=="${device}", ${systemdAttrs curInterface._iName}, RUN+="${
-                  curInterfaceScript device curInterface newInterfaces
-                }"
-                # Generate the same systemd events for both 'add' and 'move' udev events.
-                ACTION=="move", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", NAME=="${device}", ${systemdAttrs curInterface._iName}
+                # enable and prefer IPv6 privacy addresses by default
+                ACTION=="add", SUBSYSTEM=="net", RUN+="${pkgs.bash}/bin/sh -c 'echo ${sysctl-value} > /proc/sys/net/ipv6/conf/$name/use_tempaddr'"
+              '';
+          })
+          (pkgs.writeTextFile rec {
+            name = "ipv6-privacy-extensions.rules";
+            destination = "/etc/udev/rules.d/99-${name}";
+            text = concatMapStrings (
+              i:
+              let
+                opt = i.tempAddress;
+                val = tempaddrValues.${opt}.sysctl;
+                msg = tempaddrValues.${opt}.description;
+              in
               ''
-            );
-        }
-      );
-  };
+                # override to ${msg} for ${i.name}
+                ACTION=="add", SUBSYSTEM=="net", NAME=="${i.name}", RUN+="${pkgs.procps}/bin/sysctl net.ipv6.conf.${
+                  replaceStrings [ "." ] [ "/" ] i.name
+                }.use_tempaddr=${val}"
+              ''
+            ) (filter (i: i.tempAddress != cfg.tempAddresses) interfaces);
+          })
+        ]
+        ++ lib.optional (cfg.wlanInterfaces != { }) (
+          pkgs.writeTextFile {
+            name = "99-zzz-40-wlanInterfaces.rules";
+            destination = "/etc/udev/rules.d/99-zzz-40-wlanInterfaces.rules";
+            text =
+              let
+                # Collect all interfaces that are defined for a device
+                # as device:interface key:value pairs.
+                wlanDeviceInterfaces =
+                  let
+                    allDevices = unique (mapAttrsToList (_: v: v.device) cfg.wlanInterfaces);
+                    interfacesOfDevice = d: filterAttrs (_: v: v.device == d) cfg.wlanInterfaces;
+                  in
+                  genAttrs allDevices (d: interfacesOfDevice d);
+
+                # Convert device:interface key:value pairs into a list, and if it exists,
+                # place the interface which is named after the device at the beginning.
+                wlanListDeviceFirst =
+                  device: interfaces:
+                  if hasAttr device interfaces then
+                    mapAttrsToList (n: v: v // { _iName = n; }) (filterAttrs (n: _: n == device) interfaces)
+                    ++ mapAttrsToList (n: v: v // { _iName = n; }) (filterAttrs (n: _: n != device) interfaces)
+                  else
+                    mapAttrsToList (n: v: v // { _iName = n; }) interfaces;
+
+                # Udev script to execute for the default WLAN interface with the persistend udev name.
+                # The script creates the required, new WLAN interfaces interfaces and configures the
+                # existing, default interface.
+                curInterfaceScript =
+                  device: current: new:
+                  pkgs.writeScript "udev-run-script-wlan-interfaces-${device}.sh" ''
+                    #!${pkgs.runtimeShell}
+                    # Change the wireless phy device to a predictable name.
+                    ${pkgs.iw}/bin/iw phy `${pkgs.coreutils}/bin/cat /sys/class/net/$INTERFACE/phy80211/name` set name ${device}
+
+                    # Add new WLAN interfaces
+                    ${flip concatMapStrings new (i: ''
+                      ${pkgs.iw}/bin/iw phy ${device} interface add ${i._iName} type managed
+                    '')}
+
+                    # Configure the current interface
+                    ${pkgs.iw}/bin/iw dev ${device} set type ${current.type}
+                    ${optionalString (
+                      current.type == "mesh" && current.meshID != null
+                    ) "${pkgs.iw}/bin/iw dev ${device} set meshid ${current.meshID}"}
+                    ${optionalString (
+                      current.type == "monitor" && current.flags != null
+                    ) "${pkgs.iw}/bin/iw dev ${device} set monitor ${current.flags}"}
+                    ${optionalString (
+                      current.type == "managed" && current.fourAddr != null
+                    ) "${pkgs.iw}/bin/iw dev ${device} set 4addr ${if current.fourAddr then "on" else "off"}"}
+                    ${optionalString (
+                      current.mac != null
+                    ) "${pkgs.iproute2}/bin/ip link set dev ${device} address ${current.mac}"}
+                  '';
+
+                # Udev script to execute for a new WLAN interface. The script configures the new WLAN interface.
+                newInterfaceScript =
+                  new:
+                  pkgs.writeScript "udev-run-script-wlan-interfaces-${new._iName}.sh" ''
+                    #!${pkgs.runtimeShell}
+                    # Configure the new interface
+                    ${pkgs.iw}/bin/iw dev ${new._iName} set type ${new.type}
+                    ${optionalString (
+                      new.type == "mesh" && new.meshID != null
+                    ) "${pkgs.iw}/bin/iw dev ${new._iName} set meshid ${new.meshID}"}
+                    ${optionalString (
+                      new.type == "monitor" && new.flags != null
+                    ) "${pkgs.iw}/bin/iw dev ${new._iName} set monitor ${new.flags}"}
+                    ${optionalString (
+                      new.type == "managed" && new.fourAddr != null
+                    ) "${pkgs.iw}/bin/iw dev ${new._iName} set 4addr ${if new.fourAddr then "on" else "off"}"}
+                    ${optionalString (
+                      new.mac != null
+                    ) "${pkgs.iproute2}/bin/ip link set dev ${new._iName} address ${new.mac}"}
+                  '';
+
+                # Udev attributes for systemd to name the device and to create a .device target.
+                systemdAttrs =
+                  n:
+                  ''NAME:="${n}", ENV{ID_NET_NAME}="${n}", ENV{SYSTEMD_ALIAS}="/sys/subsystem/net/devices/${n}", TAG+="systemd"'';
+              in
+              flip (concatMapStringsSep "\n") (attrNames wlanDeviceInterfaces) (
+                device:
+                let
+                  interfaces = wlanListDeviceFirst device wlanDeviceInterfaces.${device};
+                  curInterface = elemAt interfaces 0;
+                  newInterfaces = drop 1 interfaces;
+                in
+                ''
+                  # It is important to have that rule first as overwriting the NAME attribute also prevents the
+                  # next rules from matching.
+                  ${flip (concatMapStringsSep "\n") (wlanListDeviceFirst device wlanDeviceInterfaces.${device}) (
+                    interface:
+                    ''ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", ENV{INTERFACE}=="${interface._iName}", ${systemdAttrs interface._iName}, RUN+="${newInterfaceScript interface}"''
+                  )}
+
+                  # Add the required, new WLAN interfaces to the default WLAN interface with the
+                  # persistent, default name as assigned by udev.
+                  ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", NAME=="${device}", ${systemdAttrs curInterface._iName}, RUN+="${
+                    curInterfaceScript device curInterface newInterfaces
+                  }"
+                  # Generate the same systemd events for both 'add' and 'move' udev events.
+                  ACTION=="move", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", NAME=="${device}", ${systemdAttrs curInterface._iName}
+                ''
+              );
+          }
+        );
+    }
+    (lib.optionalAttrs (options ? services.mstpd) {
+      services.mstpd = mkIf needsMstpd { enable = true; };
+    })
+    (lib.optionalAttrs (options ? virtualisation.vswitch) {
+      virtualisation.vswitch = mkIf (cfg.vswitches != { }) { enable = true; };
+    })
+  ];
 
 }
