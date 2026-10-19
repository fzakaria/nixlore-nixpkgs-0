From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zls_0_17: init at 0.17.0; zig, zls: default to 0.17
Date: Mon, 19 Oct 2026 18:59:58 +0000
Message-ID: <575750.c6274929665@nixpkgs.nixlore.dev>
In-Reply-To: <575750@nixpkgs.nixlore.dev>
References: <575750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575750#issuecomment-6274929665
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we split this pr into one pr that adds zls 17 and another pr that
changes the defaults and addresses breakage. I think adding zls 17 w/o
changing the default makes sense since zig 17 already exists and the
default is zig 16.

> remove them and effectively force everyone to be explicit about the
version they want.

I like this idea.

On Mon, Oct 19, 2026 at 11:40 AM Felix Bargfeldt ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/top-level/all-packages.nix
> <https://github.com/NixOS/nixpkgs/pull/575750#discussion_r4317397806>:
>
> > @@ -6707,18 +6707,19 @@ with pkgs;
>      ;
>
>    # If this is updated, the default zls version should also be updated to match the default zig version.
> -  zig = zig_0_16;
> +  zig = zig_0_17;
>
> My 2 cents: this is kind of a big bump and could break a lot of user
> configurations. Anyone who uses zig will now be using zig 17 whereas
> previously they used 16. This does not seem like something that should go
> into an otherwise routine update of the zig language server.
>
> But also idk how zig is typically updated? Has it always been wait for zls
> to get updated to the latest zig release then bump up the default zig
> version?
>
> Afaik new zig and zls versions are usually added and made the default at
> the same time like in #509719
> <https://github.com/NixOS/nixpkgs/pull/509719>. But because zls support
> for 0.17 was a bit more complicated I only added the new zig_0_17 in
> #569523 <https://github.com/NixOS/nixpkgs/pull/569523> without the
> corresponding zls_0_17 and without bumping the defaults because they are
> supposed to be kept in sync.
>
> For now I simply pinned all packages that started to fail to build to
> zig_0_16. I assume that the remaining packages that successfully build
> with 0.17 should also continue to work like before, but if that is not the
> case we can of course also do the same for the remaining dependents.
>
> Regarding the default zig and zls attrs, IMO we should either keep them
> up to date (such that they point to the latest zig/zls versions, assuming
> both are available already) or remove them and effectively force everyone
> to be explicit about the version they want. Adding {zig,zls}_latest attrs
> in addition to zig and zls might also be an idea if there actually is a
> good reason to not keep the latter up to date, but right now I don't really
> see a need for that.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/575750?email_source=notifications&email_token=A3QHV6LIOCIBXQDT64XTOYT5UZN2FA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKNJXGU4TQMRVGY42M4TFMFZW63VHMNXW23LFNZ2KKZLWMVXHJLDGN5XXIZLSL5RWY2LDNM#discussion_r4317397806>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6M7Z4LJJYKTGS3L4OT5UZN2FAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GU4TCNBQHE4DGOBTUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/A3QHV6MXL5EW27BQYQGDV5D5UZN2FA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKNJXGU4TQMRVGY42M4TFMFZW63VHMNXW23LFNZ2KKZLWMVXHJKTGN5XXIZLSL5UW64Y>
> and Android
> <https://github.com/notifications/mobile/android/A3QHV6OG6XH4Y2SRGBYU4TT5UZN2FA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKNJXGU4TQMRVGY42M4TFMFZW63VHMNXW23LFNZ2KKZLWMVXHJLTGN5XXIZLSL5QW4ZDSN5UWI>.
> Download it today!
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
