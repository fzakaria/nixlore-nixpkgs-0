From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: pURL implementation - fix checkMeta
Date: Sun, 19 Oct 2025 10:56:53 +0000
Message-ID: <453291.c3419572081@nixpkgs.nixlore.dev>
In-Reply-To: <453291@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291#issuecomment-3419572081
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I am lacking ideas how to fix this properly on the spot, thus I would like to proceed with the revert in #453322.

@wolfgangwalther a second approach was highlighted by @dramforever in matrix, this looked odd in the beginning, but maybe this is a better approach. would you feel more comfortable with this?

```
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 3a35b750d5f3..f947ea181adc 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -444,7 +444,7 @@ let
       maintainersPosition = any;
       teamsPosition = any;
 
-      identifiers = attrs;
+      identifiers = any;
     };
 
   checkMetaAttr =
```
