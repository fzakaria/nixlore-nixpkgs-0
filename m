From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.22.0 -> 0.23.0
Date: Mon, 25 Aug 2025 05:13:44 +0000
Message-ID: <435576.c3218857998@nixpkgs.nixlore.dev>
In-Reply-To: <435576@nixpkgs.nixlore.dev>
References: <435576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435576#issuecomment-3218857998
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like `azure_overrides_assign_properties_used_for_responses_url` and `env_var_overrides_loaded_auth` still fail on linux.

I think I found the issue. Those tests want to access the USER env variable which probably isn't set during the check phase in nix. See

https://github.com/openai/codex/blob/29a40864dce65369f9aa144d2751586feb245a13/codex-rs/core/tests/client.rs#L599

and

https://github.com/openai/codex/blob/29a40864dce65369f9aa144d2751586feb245a13/codex-rs/core/tests/client.rs#L675

where the values are not present.
