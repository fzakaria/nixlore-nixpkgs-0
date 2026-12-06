From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/acme: default keyType policy
Date: Sun, 06 Dec 2026 02:30:41 +0000
Message-ID: <597512.c7449992047@nixpkgs.nixlore.dev>
In-Reply-To: <597512@nixpkgs.nixlore.dev>
References: <597512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597512#issuecomment-7449992047
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks, thanks for opening an issue to discuss this.

The NixOS acme module is generally very cautious about causing certificates to regenerate. The module takes great care to ensure that the generated certs match the system configuration.

Having an explicit default in the module allows us to do two things:

- We can control when NixOS user's certificates regenerate when they rely on default values.
- We can express this in the release notes so there are no hidden gotchas for users

If we don't do this, it would be up to each user to ensure that they read the lego release notes before updating their system to ensure that a change in upstream default values doesn't affect them. They would also need to know what values the NixOS module does set explicit defaults for. If the key type changed from under the module, that would break some of the guarantees we provide about what certs reside in a specific `certHash` directory, and we would be relying on lego to do the right thing if the key type changes which we historically (and currently) have never done.

I think this is a lot to ask of users. I like to think that the acme module is set-and-forget, as most people want to expend the minimal amount of effort configuring certificates. For this and the reasons above, I don't think we will rely on lego for the default keyType. For power users, setting a value in `security.acme.defaults.keyType` (and soon `accountKeyType`, see #597441) is convenient and provides ownership/responsibility to the user.

I hope this makes sense. I will be closing this issue later unless there's major objections. As for general policies I think that's a separate discussion but I wouldn't mind your 2 cents on what you would expect a policy document to contain?
