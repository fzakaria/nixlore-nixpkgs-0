From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.galene: fix stream test
Date: Thu, 05 Nov 2026 09:51:55 +0000
Message-ID: <583513.rc4478949697@nixpkgs.nixlore.dev>
In-Reply-To: <583513.rc4478525720@nixpkgs.nixlore.dev>
References: <583513@nixpkgs.nixlore.dev> <583513.rc4478525720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583513#discussion_r4478949697
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix

It works because `tests = nixosTests.galene;` is not the usual `tests = { inherit (nixosTests) galene; };` which is what many other packages use. If you try that without `recurseForDerivations` it will not work.

I think you can remove it and keep `tests = nixosTests.galene;` sorry for the confusion.

(also please mark this thread as resolved)
