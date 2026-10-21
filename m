From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tola: 0.8.0 -> 0.8.1
Date: Wed, 21 Oct 2026 16:27:54 +0000
Message-ID: <576712.c6321012076@nixpkgs.nixlore.dev>
In-Reply-To: <576712@nixpkgs.nixlore.dev>
References: <576712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576712#issuecomment-6321012076
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Darwin failure seems to be sandbox related, so it needs `__darwinAllowLocalNetworking = true;` and probably needs to skip tests that failed with `unable to start FSEvent stream` on darwin.
> 
> Instead of skipping those tests, would a narrow `sandboxProfile` allow be acceptable?
> 
> ```nix
> __darwinAllowLocalNetworking = true;
> sandboxProfile = ''
>   (allow mach-lookup (global-name "com.apple.FSEvents"))
> ''
> ```

While that works, I've only seen the sandboxProfile approach used in a handful of core packages like dotnet and nodejs tooling. Since tola is a leaf package, I'd recommend just skipping those specific test modules on darwin rather than poking holes in the macOS sandbox.

```
__darwinAllowLocalNetworking = true;

checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
  # FSEvents is unavailable in the darwin sandbox
  "--skip=dev::rebuild::tests::failed_font_reads_remain_watched"
  "--skip=dev::rebuild::tests::rejected_config_frees_generator_events"
  "--skip=dev::watch::fs::tests::failed_candidate_keeps_hook_inputs"
  "--skip=dev::watch::fs::tests::failed_chain_retry_follows_recorded_hook_output"
  "--skip=dev::watch::fs::tests::failed_hook_outputs_never_suppress"
  "--skip=dev::watch::fs::tests::missing_candidate_inputs_wake_recovery"
  "--skip=dev::watch::fs::tests::repaired_package_input_rechecks_once"
];
```
