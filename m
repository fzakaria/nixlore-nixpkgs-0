From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.22.0 -> 0.23.0
Date: Tue, 03 Mar 2026 20:31:20 +0000
Message-ID: <490484.r3884888960@nixpkgs.nixlore.dev>
In-Reply-To: <490484@nixpkgs.nixlore.dev>
References: <490484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490484#pullrequestreview-3884888960
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix lychee tests, you need to add `cacert` to `buildInputs` of `lycheeLinkCheck`:

```patch
diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
index ec0aa4c7f305..51e2d2193c9d 100644
--- a/pkgs/build-support/testers/lychee.nix
+++ b/pkgs/build-support/testers/lychee.nix
@@ -1,4 +1,5 @@
 deps@{
+  cacert,
   formats,
   lib,
   lychee,
@@ -41,6 +42,7 @@ let
       name = "lychee-link-check";
       inherit site;
       nativeBuildInputs = [ finalAttrs.passthru.lychee ];
+      buildInputs = [ cacert ];
       configFile = (formats.toml { }).generate "lychee.toml" finalAttrs.passthru.config;
 
       # These can be overridden with overrideAttrs if needed.

```


Edit: I don't think cacert needs to be present at runtime, as we can reasonably expect downstream users to have impure ca-certificates either on NixOS or other distros. The only edge case is usage of lychee within Nix builds, where cacert is explictly needed.
