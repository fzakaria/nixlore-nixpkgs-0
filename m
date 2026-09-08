From: "jfkapcba" <jfkapcba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netexec: fix broken ldap protocol
Date: Tue, 08 Sep 2026 17:26:04 +0000
Message-ID: <561335.patch.92b516ac6906@nixpkgs.nixlore.dev>
In-Reply-To: <561335@nixpkgs.nixlore.dev>
References: <561335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561335/commits/92b516ac6906825da41b1af7c233974f2c2bed55
X-GitHub-Login: jfkapcba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation overrides impacket to fortra/impacket commit caba5fac
(the revision NetExec 1.5.1 pins in its poetry.lock), which adds the
`signing` / channel-binding arguments to `LDAPConnection.__init__`
that NetExec's ldap protocol relies on.

The recorded `hash` did not match that revision, though. A
fetchFromGitHub FOD is content-addressed by its hash, and the output
for the recorded hash is already on cache.nixos.org, so Nix
substituted a stale impacket 0.13.0 source and never fetched caba5fac.
Because impacket 0.13.0 still satisfies certipy-ad's `impacket~=0.13.0`
constraint, the build succeeded, but every `nxc ldap ...` invocation
crashed at startup in check_ldap_signing:

    TypeError: LDAPConnection.__init__() got an unexpected keyword
    argument 'signing'

Correct the hash to the one produced by rev caba5fac (impacket
0.14.0). That impacket no longer satisfies certipy-ad's runtime
dependency check, so also relax certipy-ad's impacket constraint.

Verified by building the derivation and running `nxc ldap` against a
test Samba AD DC: authentication and user enumeration now succeed.

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
(cherry picked from commit e0cb6162db15ce39dd13d168e5dc6a8d5e563dce)
---
 pkgs/by-name/ne/netexec/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
index b3974dc5fe7b..f7f6a8f86afd 100644
--- a/pkgs/by-name/ne/netexec/package.nix
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -15,7 +15,7 @@ let
           owner = "fortra";
           repo = "impacket";
           rev = "caba5facdd3a01b5d0decc6daf5871839f22f792";
-          hash = "sha256-jyn5qSSAipGYhHm2EROwDHa227mnmW+d+0H0/++i1OY=";
+          hash = "sha256-W7wXgUq34xzqbi/vEyUoKguaBmKeKGd6u3Oce39JHFc=";
         };
         # Fix version to be compliant with Python packaging rules
         postPatch = ''
@@ -23,6 +23,11 @@ let
             --replace 'version="{}.{}.{}.{}{}"' 'version="{}.{}.{}"'
         '';
       };
+      certipy-ad = super.certipy-ad.overridePythonAttrs (old: {
+        # NetExec pins impacket to a 0.14.0 dev revision; certipy-ad still
+        # declares impacket~=0.13.0, so relax it to build against 0.14.0.
+        pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [ "impacket" ];
+      });
     };
   };
 in
