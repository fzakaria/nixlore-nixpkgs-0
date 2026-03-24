From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nglview: fix build
Date: Tue, 24 Mar 2026 15:46:34 +0000
Message-ID: <502634.c4119344110@nixpkgs.nixlore.dev>
In-Reply-To: <502634@nixpkgs.nixlore.dev>
References: <502634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502634#issuecomment-4119344110
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval fails:
```
error: attribute 'tag' missing
       at /nix/store/y039qn6s8djb4gay73m5pqpw4zzpddk9-source/pkgs/development/python-modules/nglview/default.nix:70:70:
           69|     homepage = "https://github.com/nglviewer/nglview";
           70|     changelog = "[https://github.com/nglviewer/nglview/releases/tag/${src.tag}](https://github.com/nglviewer/nglview/releases/tag/$%7Bsrc.tag%7D)";
             |                                                                      ^
           71|     license = lib.licenses.mit;
Command exited with non-zero status 1
```
(`src.tag` does not exist any more with the switch to fetchpipy).
