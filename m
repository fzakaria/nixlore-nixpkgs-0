From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: add 'extraConfig' option
Date: Fri, 01 May 2026 18:08:02 +0000
Message-ID: <507312.r4212351433@nixpkgs.nixlore.dev>
In-Reply-To: <507312@nixpkgs.nixlore.dev>
References: <507312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507312#pullrequestreview-4212351433
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello, after using the `nixosTests` framework for unit testing, I found that the original code has issues that prevent it from building properly. Additionally, with AI-assisted code review, I discovered some other configuration code issues that need to be fixed.

If you want to perform unit testing, you can apply the following patch to the code and run the tests by following these steps:
``` diff
diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
index d281cf7768d7..32a4aa6028ac 100644
--- a/nixos/modules/services/networking/frp.nix
+++ b/nixos/modules/services/networking/frp.nix
@@ -118,7 +118,7 @@ in
         settings =
           options.settings
           // lib.optionalAttrs (options.extraConfig != "") {
-            includes = [ extraConfigFile.path ];
+            includes = [ extraConfigFile.content ];
           };
         configFile = settingsFormat.generate "${serviceName}.toml" settings;
         isClient = (options.role == "client");
diff --git a/nixos/tests/frp.nix b/nixos/tests/frp.nix
index 48c4e2bc842c..49b2e5611953 100644
--- a/nixos/tests/frp.nix
+++ b/nixos/tests/frp.nix
@@ -87,6 +87,15 @@ in
             }
           ];
         };
+        extraConfig = ''
+          {{- range $_, $v := parseNumberRangePair "6000-6006,6007" "6000-6006,6007" }}
+          [[proxies]]
+          name = "tcp-{{ $v.First }}"
+          type = "tcp"
+          localPort = {{ $v.First }}
+          remotePort = {{ $v.Second }}
+          {{- end }}
+        '';
       };
     };
   }
```
1. `nix build .#nixosTests.frp.driver`
2. `./result/bin/nixos-test-driver`

This patch contains only rough unit test code and requires further refinement before it can be merged into the PR. I recommend adding the `extraConfig` section to nixosTests to prevent service errors caused by API changes during versioning updates.

Some suggestion was generated with AI assistance, and I have manually verified this portion to confirm there are no hallucinations. If you have any questions, please feel free to ask.
