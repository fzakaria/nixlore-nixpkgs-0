From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Sat, 17 Jan 2026 20:05:34 +0000
Message-ID: <480392.c3764280700@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3764280700
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really think moving this to `buildInputs` is a bad idea.  `wrapPython` itself is running on the build platform, and that's what `nativeBuildInputs` is for.  It might accidentally work due to it being a shell function that can be sourced on build, but it wouldn't work if it used an executable script or binary.

I'm almost certain the correct approach is to use the target platform as the default for wrapping, and possibly add support for --build, like with patch-shebangs.

@jtojnar it looks like you have made the majority of recent changes to that script.  What do you think?
