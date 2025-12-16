From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Tue, 16 Dec 2025 08:09:00 +0000
Message-ID: <470163.r3581798975@nixpkgs.nixlore.dev>
In-Reply-To: <470163@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#pullrequestreview-3581798975
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > 2. What about renaming this package ? `python-ciel` sounds to me like a python binding for [ciel package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ci/ciel/package.nix) which is unrelated to this package. What about renaming it to `pdk-ciel` ?
> > ```
> 
> I'm not married to the name, what do you think @eljamm? The existing nix ciel package refers to ciel-rs on Github, this python-ciel is called ciel on Github and ciel in pyp. Unfortunately both ciel-rs and this python-ceil add a ceil command to /usr/bin. What do you think?

Yes, I believe that's the reason why Ivan suggested renaming this, because if we also called this `ciel` it would conflict with the existing package. We sadly can't do anything about the command conflict (but users can use [`lib.hiPrio`](https://noogle.dev/f/lib/hiPrio) and [`lib.lowPrio`](https://noogle.dev/f/lib/lowPrio) to manage this if both are installed to the same system.)
