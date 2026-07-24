From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.swh-export: 1.11.7 -> 1.11.8
Date: Fri, 24 Jul 2026 15:27:32 +0000
Message-ID: <545038.c5071526858@nixpkgs.nixlore.dev>
In-Reply-To: <545038@nixpkgs.nixlore.dev>
References: <545038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545038#issuecomment-5071526858
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/development/python-modules/swh-export/default.nix b/pkgs/development/python-modules/swh-export/default.nix
index 0190098afa1c..67512766db5c 100644
--- a/pkgs/development/python-modules/swh-export/default.nix
+++ b/pkgs/development/python-modules/swh-export/default.nix
@@ -61,6 +61,9 @@ buildPythonPackage (finalAttrs: {
     export TZDIR=${tzdata}/${python.sitePackages}/tzdata/zoneinfo
   '';
 
+  # Kafka tests use librdkafka's mock broker bound to the loopback interface.
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "swh.export" ];
 
   nativeCheckInputs = [
```
