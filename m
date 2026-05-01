From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_chroma:_2.24.0_=E2=86=92_2.24.1?=
Date: Fri, 01 May 2026 21:58:36 +0000
Message-ID: <515628.c4361835946@nixpkgs.nixlore.dev>
In-Reply-To: <515628@nixpkgs.nixlore.dev>
References: <515628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515628#issuecomment-4361835946
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested on my weblog using

```kdl
// nix/tamal/manifest.kdl
version "1.1.0"
patches {
	chroma-2_24_1 "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/515628.patch"
}
inputs {
	nixpkgs {
		archive {
			url "https://github.com/NixOS/nixpkgs/archive/{{fresh_value}}.tar.gz"
		}
		hash algorithm=SHA-256
		fresh-cmd {
			$ git ls-remote "https://github.com/NixOS/nixpkgs.git" --branches nixpkgs-unstable
			| cut -f1
		}
		patches chroma-2_24_1
	}
}
```
