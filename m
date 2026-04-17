From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: remove 'banner' option, in favour of settings.Banner
Date: Fri, 17 Apr 2026 11:52:41 +0000
Message-ID: <509507.c4267739067@nixpkgs.nixlore.dev>
In-Reply-To: <509507@nixpkgs.nixlore.dev>
References: <509507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509507#issuecomment-4267739067
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [tomfitzhenry](https://github.com/tomfitzhenry) [force-pushed](https://github.com/NixOS/nixpkgs/compare/81494a8b9e46b2549812cc829369caf5e489fc4a..667a124021ed1d8bbdb1cf66a61499f4fdd7afcd) the sshd-no-banner branch from [81494a8](https://github.com/NixOS/nixpkgs/commit/81494a8b9e46b2549812cc829369caf5e489fc4a) to [667a124](https://github.com/NixOS/nixpkgs/commit/667a124021ed1d8bbdb1cf66a61499f4fdd7afcd) 
[now](https://github.com/NixOS/nixpkgs/pull/509507#event-24605728051)

I updated the PR to make the example option simpler. (The previous one wasn't quite correct.)

```
$ jj interdiff --git --from 81494a8 --to 667a124
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 676ef5c96a..36825e1d50 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -725,7 +725,7 @@
                 description = ''
                   The file whose contents are sent to the remote user before authentication.
                 '';
-                example = lib.literalExpression ''pkgs.writeText "banner" "Welcome!"'';
+                example = "/etc/ssh/banner";
               };
             };
           }
```

@teto, PTAL and re-approval if you're happy.
