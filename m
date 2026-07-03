From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 19:38:14 +0000
Message-ID: <537261.c4878960321@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4878960321
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason I like credentials so much is that I don't have to worry about giving random service-users access to the keys-groups such that they can enter the directory /run/secrets (sops-nix) or equivalent for other tools and worry about properly set up permissions.
I can just dump anything as root:root in there on activation and systemd does the rest.

I'm just discovering systemd credentials management but it looks really clean!

> I think one more argument against it is that there are multiple ways to inject credentials into systemd (LoadCredentialEncrypted, ImportCredential et al.).

I don't really understand this first point because the current patch is also limited to LoadCredential

> With the current patch we don't do it because we do not modify the values passed to settings and the service-unit can stil be modified.
> By forcing everyone to use LoadCredential with an abstraction that is hard-wired into RFC42 (and IIRC rfc42's goal is to be a relatively dumb mapping over upstream's config files without any magic) we lock people out from doing that completely.

That's why i talked about an option to enable/disable this behaviour. However it's true that most services are not doing any magic in the settings option and it would probably be a bit weird

> generally my impression is that when we try to abstract over too much in modules, the abstraction becomes bad (one example is a lot of the modules with nginx-integration that fall apart once your reverse-proxy is on a different node).

Completely agree with this one as a caddy user :joy: 

> And then we'd have two distinct ways of managing secrets here, no?

I was thinking of replacing the current implementation by the one i described, not multiple ways of doing the same thing

>  it seems a bit excessive to have this much code (and this is something we'll have either way when we want to dynamically determine all _file options) for managing a few credentials and then have a switch to turn this off.

To be honest i underestimated how much code it would involve. Now that i see it, i'm leaning towards your stance
