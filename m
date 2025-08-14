From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Thu, 14 Aug 2025 20:24:49 +0000
Message-ID: <428568.rc2277652007@nixpkgs.nixlore.dev>
In-Reply-To: <428568.rc2265456340@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev> <428568.rc2265456340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2277652007
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -178,6 +178,8 @@
>  
>  - `services.ntpd-rs` now performs configuration validation.
>  
> +- Immich now has support for [VectorChord](https://github.com/tensorchord/VectorChord) when using the PostgreSQL configuration provided by `services.immich.database.enable`, which replaces `pgvecto-rs`. VectorChord support can be toggled with the option `services.immich.database.enableVectorChord`. Additionally, `pgvecto-rs` support is now disabled from NixOS 25.11 onwards using the option `services.immich.database.enableVectors`. This option will be removed fully in the future once Immich drops support for `pgvecto-rs` fully. See [Immich migration instructions](#module-services-immich-vectorchord-migration)

@mertalev Hm... my understanding is that would be a breaking change and we wouldn't be able to continue backporting Immich updates to NixOS 25.05.
It would help a lot to have pgvecto.rs support at least until the end of November (when NixOS 25.11 releases), but obviously I (we) don't want to force you (and the other Immich devs) into maintaining support for it.

---

cc immich nixos maintainers (again 😅): @dotlambda @jvanbruegge @Scrumplex @titaniumtown

If we can get support until November, I think it could be doable to:
- backport this PR to 25.05
- add to the 25.11 release notes that you must migrate to vectorchord before upgrading to 25.11
- once upstream drops support for pgvecto.rs (shortly after November), we could remove the options related to pgvecto.rs mid-cycle, since they would be no-op (or even before the 25.11 release in anticipation?)

Let me know if there are other options I'm not thinking about, I'm not very familiar with how strict the breaking changes policy is in nixpkgs.

PS: regarding breaking changes in Immich, we're having a related discussion in https://github.com/NixOS/nixpkgs/pull/432932
