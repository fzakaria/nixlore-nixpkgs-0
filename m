From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyopenjtalk-plus: init at 0.4.1.post9, enable japanese support on piper-tts
Date: Wed, 26 Aug 2026 00:37:32 +0000
Message-ID: <556403.rc3858705671@nixpkgs.nixlore.dev>
In-Reply-To: <556403.rc3854491059@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev> <556403.rc3854491059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403#discussion_r3858705671
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
> @@ -83,7 +84,8 @@ python3Packages.buildPythonApplication rec {
>      ]
>      ++ lib.optionals withTrain optional-dependencies.train
>      ++ lib.optionals withHTTP optional-dependencies.http
> -    ++ lib.optionals withAlignment optional-dependencies.alignment;
> +    ++ lib.optionals withAlignment optional-dependencies.alignment
> +    ++ lib.optionals withJapanese optional-dependencies.ja;

Sorted, and additionally sorted the `optional-dependencies` attribute too. Not so sure I like it though, it rips the two languages (zh, ja) apart. What do you think: leave as is now or change it back to be the same order as [upstream](https://github.com/OHF-Voice/piper1-gpl/blob/b2758261878e4d832acb208e33915df8954ae2d4/setup.py#L70)?
