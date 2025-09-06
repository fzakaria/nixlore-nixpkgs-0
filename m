From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sat, 06 Sep 2025 03:38:45 +0000
Message-ID: <433247.rc2326423548@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2314741201@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2314741201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2326423548
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/cmake-fixes-7_9.patch b/pkgs/development/python-modules/cadquery-ocp/cmake-fixes-7_9.patch

I think we can definitely collapse the last derivation but there have been some changes upstream that in my mind require two derivations. (I forgot to update the comments, sorry!) The updated build system now generates bindings in the CMake build phase instead of the configure phase. Putting two separate CMake builds into one derivation would likely require some hackery that we should avoid.
