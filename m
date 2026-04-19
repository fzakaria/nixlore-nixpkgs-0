From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings.concatLines: call concatStringsSep directly
Date: Sun, 19 Apr 2026 18:06:11 +0000
Message-ID: <506077.c4276500982@nixpkgs.nixlore.dev>
In-Reply-To: <506077@nixpkgs.nixlore.dev>
References: <506077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506077#issuecomment-4276500982
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it intentional that this has changed the behavior of `concatLines` when passed an empty list? It now always returns `"\n"` even for an empty list (it previously just returned an empty string). This has broken some scripts of mine that use the bash `read` builtin to read `concatLines`-generated files, as now they contain a single empty line instead of being completely empty for empty lists.
