From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Allow null values for publicKey and privateKeyFile
Date: Tue, 25 Nov 2025 10:52:37 +0000
Message-ID: <464064.c3575019158@nixpkgs.nixlore.dev>
In-Reply-To: <464064@nixpkgs.nixlore.dev>
References: <464064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464064#issuecomment-3575019158
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @N4CH723HR3R, I'm not sure I understand what's blocking you, can't you use `sops-nix` to provision `privateKeyFile` and use `rad-system` (the wrapper for `rad`)?
This said, beware that by design using `rad-system` with this service
is mostly limited to functionalities related to seeding,
for development there is a `services.radicle` module in `home-manager`
(which requires to unencrypt the key though because it cannot prompt for its password,
at least until better support by radicle).
