From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 17:16:50 +0000
Message-ID: <537261.c4878271592@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4878271592
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one more argument against it is that there are multiple ways to inject credentials into systemd (LoadCredentialEncrypted, ImportCredential et al.). By forcing everyone to use LoadCredential with an abstraction that is hard-wired into RFC42 (and IIRC rfc42's goal is to be a relatively dumb mapping over upstream's config files _without_ any magic) we lock people out from doing that completely.

With the current patch we don't do it because we do not modify the values passed to `settings` and the service-unit can stil be modified.

> We could argue that, nixos/systemd hardening prevents us from using the _file arguments directly.

I mean, it's not only this: the reason I like credentials so much is that I don't have to worry about giving random service-users access to the `keys`-groups such that they can enter the directory `/run/secrets` (sops-nix) or equivalent for other tools and worry about properly set up permissions.

I can just dump anything as `root:root` in there on activation and systemd does the rest.

So my perspective is that this makes it generally easier to work with secret files and I disagree about this being a special-case from hardening.

>  So adding an automatic process to use them as explained in the MAS documentation implies things that the end user should not have to care about.

Can you explain what you mean by that?

> To me the goal of nixos modules is to abstract the complicated and/or boring things to make the deployment of services easier.

To a certain extent, sure.
My problem is however that we'd restrict people in how they can manage secrets (see my first point in this post) and generally my impression is that when we try to abstract over too much in modules, the abstraction becomes bad (one example is a lot of the modules with nginx-integration that fall apart once your reverse-proxy is on a different node).

For secret management there are surprisingly many approaches and I believe having a wrapper and allowing people to use CREDENTIALS_DIRECTORY is already very small overhead. And customizing things to your needs by e.g. adding new service settings to a systemd-service is another strength of the module-system.

You're certainly right to a large with this stance, however I disagree on maximizing this.

> possibly gated behind an autoLoadCredentials option

And then we'd have two _distinct_ ways of managing secrets here, no?

Don't get me wrong, escape hatches from sane defaults are good, but it seems a bit excessive to have this much code (and this is something we'll have either way when we want to dynamically determine all _file options) for managing a few credentials and then have a switch to turn this off.

I used to work at a company where in my team people were regularly complaining about NixOS-modules giving you three options to do the same thing making things confusing if you just need to get on with deploying a small thing. And to me it seems we're about to build another such case in here.

---

So all in all, while I do have sympathy for this idea, I'm slowly converging to being opposed to that proposal the more I think of this.
