From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libldac-dec: wireplumber crashes when receiving ldac audio over bluetooth
Date: Sat, 18 Apr 2026 01:34:59 +0000
Message-ID: <511056.c4272308454@nixpkgs.nixlore.dev>
In-Reply-To: <511056@nixpkgs.nixlore.dev>
References: <511056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511056#issuecomment-4272308454
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

urgh, symbol conflict! `ldacBT_get_handle()` is in both `ldacBT` and `libldac-dec`. the initialization of the `ldac_dec` object actually called the function from `ldacBT`.

so, i think pipewire cannot depend on both, it's either/or. `libldac-dec` seems to provide encoding functions as well.
