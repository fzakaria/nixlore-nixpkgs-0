From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: add globalRules option
Date: Mon, 06 Jul 2026 23:12:13 +0000
Message-ID: <539011.c4898447756@nixpkgs.nixlore.dev>
In-Reply-To: <539011@nixpkgs.nixlore.dev>
References: <539011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539011#issuecomment-4898447756
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the way `security.pam` currently works*, it does need a mechanism for configuring "global" or "default" rules. I mentioned that [here](https://discourse.nixos.org/t/what-do-you-want-from-pam-security-pam-in-nixos/33265/20?u=majiir) in point 3, and it's an issue that comes up a lot. So, I definitely get where you're coming from with the change.

That being said, I don't think that the specific mechanism proposed here is the right solution:

1. The proposed code using `//` will clobber any global rules with service-specific rules. But a user might want to configure _part of_ a rule globally, e.g. configuring the `cue` setting for `pam_u2f` globally and then toggling the rule on and off for specific services. You could switch to `recursiveUpdate`, but it's not clear whether rules should merge, replace, or error when there are conflicts. The answer is different for different kinds of rules.

2. Rules aren't at the right altitude for composable configurations. Higher-level options (i.e. those in `pamOpts`, which are the service-level options) are more composable. For example, I could set `u2f.enable` in a service and `u2f.settings.cue` as a global, and that would more cleanly merge.

If you really need the ability to define custom rules _and_ make them apply to every service by default, then I think a better solution is to first make services composable as in (2), and then add something like an `extraRules` option to the service-level config. This way, you could define `extraRules` on the "global" service, and now every service inherits those `extraRules`; but the rules that are generated from the higher-level options are generated from an already-composed config.

I tried a couple times to implement a `serviceDefaults` option. I kept running into trouble with using the module system to apply the defaults to the service-level configs in an attrset. It turned into a rabbit hole, and it seems this is a known issue with the module system. Maybe you can take a stab at solving that puzzle?

Also, I'm curious to hear about your use case! What specifically would you want to configure with a global rules option?

---

*The way `security.pam` _currently_ works gives each PAM service a flat rules file. But if you look at any other Linux distro, they define common rules in the `login`service, and then use `include`/`substack` rules in other services that want to pull in the same rules. If we adopted a similar strategy in NixOS, then this "global rules" use case would mostly evaporate. Users could instead use `login` or define custom services to pull in. **IMO, this is worth exploring as an alternative to global configuration.**
