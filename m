From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprquickframe: init at 1.1.0
Date: Thu, 30 Jul 2026 17:29:51 +0000
Message-ID: <499296.c5134156138@nixpkgs.nixlore.dev>
In-Reply-To: <499296@nixpkgs.nixlore.dev>
References: <499296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499296#issuecomment-5134156138
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed a lint fix. `Lint / nixpkgs-vet` was failing on two rules that apply to new packages:

- [NPV-164](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164) - `strictDeps` unset
- [NPV-166](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166) - `__structuredAttrs` unset

Both are now set and `nixpkgs-vet` passes. Rebuilt afterwards rather than just re-evaluating, since `__structuredAttrs` changes how list attributes reach the builder - no fallout here, the Qt wrapping still works.

---

disclosure per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was drafted with Claude Code (claude-opus-5).
