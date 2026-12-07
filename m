From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duperemove: modernize
Date: Mon, 07 Dec 2026 18:21:03 +0000
Message-ID: <598832.c7491815275@nixpkgs.nixlore.dev>
In-Reply-To: <598832@nixpkgs.nixlore.dev>
References: <598832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598832#issuecomment-7491815275
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No Ive always used makeFlags so im just wondering if i should switch to env?

I will say makeFlags is more clear imo

On Mon, Dec 7, 2026 at 10:19 AM dish ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> <https://github.com/NixOS/nixpkgs/pull/598832#discussion_r4829984509>
> ------------------------------
>
> In pkgs/by-name/du/duperemove/package.nix
> <https://github.com/NixOS/nixpkgs/pull/598832#discussion_r4829984509>:
>
> >      sqlite
> >      util-linux
> >      xxhash
> >    ];
> >
> > -  makeFlags = [
> > -    "PREFIX=${placeholder "out"}"
> > -    "VERSION=v${finalAttrs.version}"
> > -  ];
> > +  env = {
>
> I've always used it as it allows for less string interpolation and ensures
> that env vars are properly set everywhere, but if you don't want this
> change I can revert it.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/598832#discussion_r4829984509> or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6MDR7EZTTDGYCAQKE3543YCXBFGORXXA2LDOOKIFJLWMFWHKZNHGQ2TIMRXGE3KI5DZOBS2U4TFOBXXG2LUN5ZHTAVFOZQWY5LFVI3DEMRXGA4TOOJTGSSHI6LQMWZXA5LMNRPXEZLROVSXG5C7OJSXM2LFO6BKK5TBNR2WLKRVGY4TMNJUGY3TKNFEOR4XAZNMOB2WY3C7OJSXC5LFON2IFJLWMFWHKZNKGY4DKMJZG4YTQNBSUR2HS4DFUVUXG43VMWVGC5DUOJUWE5LUMVZZJAVFOZQWY5LFUR2HE5LFURXGC3LFXN2GQ4TFMFSF64DBOJ2GSY3JOBQW45C7MFRXI2LWNF2HTAVFOZQWY5LFVRYHK3DML5ZGK4LVMVZXJJDOMFWWLK3UNBZGKYLEL52HS4DFQKSXMYLMOVS2I5DSOVS2I3TBNVS2453BORRWQX3BMN2GS5TJOR4YFJLWMFWHKZNIGM2TONZYGM3TDJDOMFWWLKDBMN2G64S7NFSKO5DSNFTWOZLSWVYHK3DML5ZGK4LVMVZXIX3SMV3GSZLXMVSKY43VMJVGKY3UL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXO>
> .
> You are receiving this email because you commented on the thread.
>
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>
> .
>
>
