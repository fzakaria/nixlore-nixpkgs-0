From: "AkosSeres" <seresakos2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-cli: prefer IPv4 for Gradle on Darwin
Date: Sun, 20 Sep 2026 14:29:55 +0000
Message-ID: <565250.patch.6db956662707@nixpkgs.nixlore.dev>
In-Reply-To: <565250@nixpkgs.nixlore.dev>
References: <565250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565250/commits/6db9566627076ab7ca4354d10745120b4285d383
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index 0e8d93d5c7e6..ddcd3ad5bb88 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  env.JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+
   # Use the JDK for building
   gradleFlags = [
     "-Dfile.encoding=utf-8"
