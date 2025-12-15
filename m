From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.jcef: fix missing cef_server
Date: Mon, 15 Dec 2025 15:52:26 +0000
Message-ID: <470840.c3656374132@nixpkgs.nixlore.dev>
In-Reply-To: <470840@nixpkgs.nixlore.dev>
References: <470840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470840#issuecomment-3656374132
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pokon548 Could you please check the animeko changes?

jetbrains.jdk now ships `cef_server` and this breaks `animeko` because current build trieds to run patchelf on `cef_server` again but `animeko` did not declare all buildInputs. 

The simplest fix is to just add missing dependencies. However, I'm wondering if we can filter `cef_server` out since it is already patched.
