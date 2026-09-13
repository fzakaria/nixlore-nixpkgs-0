From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcap_ng: 0.9.3 -> 0.9.5
Date: Sun, 13 Sep 2026 07:42:20 +0000
Message-ID: <555423.c5652014892@nixpkgs.nixlore.dev>
In-Reply-To: <555423@nixpkgs.nixlore.dev>
References: <555423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555423#issuecomment-5652014892
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reported upstream as https://github.com/stevegrubb/libcap-ng/issues/85. There is a relatively trivial fix i can push though:
```diff
diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index cda180fb5d72..62e080ce9e75 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # assumption: build machine runs linux kernel 5.0 or newer
   # see https://github.com/stevegrubb/libcap-ng?tab=readme-ov-file#note-to-distributions
-  doCheck = true;
+  doCheck = !stdenv.hostPlatform.isStatic; # symbol collision in test file compilation
 
   pythonImportsCheck = [
     "capng"
```
