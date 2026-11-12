From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: fix hash
Date: Thu, 12 Nov 2026 18:37:26 +0000
Message-ID: <587147.c6832552821@nixpkgs.nixlore.dev>
In-Reply-To: <587147@nixpkgs.nixlore.dev>
References: <587147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587147#issuecomment-6832552821
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Luckily cache.nixos.org had the old source, so here's the diff:

```
$ diff -uNr /nix/store/5wksvvw5hdg6m38ddv2imq5wy3a33agz-source /nix/store/w074znbnmnjj2bn9y6hcfaxh2qxzvd1w-source
diff -uNr /nix/store/5wksvvw5hdg6m38ddv2imq5wy3a33agz-source/tools/make-version.py /nix/store/w074znbnmnjj2bn9y6hcfaxh2qxzvd1w-source/tools/make-version.py
--- /nix/store/5wksvvw5hdg6m38ddv2imq5wy3a33agz-source/tools/make-version.py    1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/w074znbnmnjj2bn9y6hcfaxh2qxzvd1w-source/tools/make-version.py    1970-01-01 01:00:01.000000000 +0100
@@ -49,7 +49,7 @@
 # git archive did not replace the $Format string, which
 # means that this not a git archive.
 GIT_EXPORT_SUBST_H = '2d548b197c7582332f143c15259e1650aff7cc26'
-GIT_EXPORT_SUBST_D = 'tag: v4.6.9, refs/merge-requests/26613/head, refs/keep-around/2d548b197c7582332f143c15259e1650aff7cc26, refs/environments/windows-package/deployments/9436, refs/environments/windows-package/deployments/9435, refs/environments/macos-package/deployments/9437'
+GIT_EXPORT_SUBST_D = 'tag: v4.6.9, refs/keep-around/2d548b197c7582332f143c15259e1650aff7cc26, refs/environments/windows-package/deployments/9436, refs/environments/windows-package/deployments/9435, refs/environments/macos-package/deployments/9437'
 IS_GIT_ARCHIVE = not GIT_EXPORT_SUBST_H.startswith('$Format')
```
