From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Tue, 09 Sep 2025 00:31:11 +0000
Message-ID: <436350.c3268447488@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3268447488
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't do that `inherit`. It does not share the override call and will macro-expsnd to doing it for every single attribute. You need a `let`. Yes this is horrible.
