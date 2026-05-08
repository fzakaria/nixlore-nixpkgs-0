From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: nonempty `serverConfig` silently triggers legacy default mode
Date: Fri, 08 May 2026 09:32:09 +0000
Message-ID: <516998.c4405333098@nixpkgs.nixlore.dev>
In-Reply-To: <516998@nixpkgs.nixlore.dev>
References: <516998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516998#issuecomment-4405333098
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice digging, I had a look at the qbit repo but couldn't find this PR. I can understand this point:
> If we ever change defaults it should affect only new users. Old users should continue with what they were used to.

However, the old/new user doesn't work well in our case. As you've found out. The impact on current users of this model is luckily not that big, as it's only one setting.

For possible changes to the modules. I'm not necessarily against making a breaking change. As long as we communicate it clearly in the release notes etc. However I have some hesitation about adding `lib.mkDefault`:
- By adding a default the current code would write a non empty config all the time. Also for user that don't use `serverConfig`. We'd need to add some logic that makes it possible to use the service and only change settings interactively. Without changes all interactive changes to the settings are lost for all users, not only the ones using a declarative config.
- We'd be mirroring upstreams `changedDefaults`. This might create some maintenance burden, although they don't see to change it often as you pointed out.

The simplest fix is just to make users aware of this in the option description. Like you also proposed. For me this would be enough. Because the current behavior doesn't have a big impact on current users. And with a documentation change no (breaking) changes to the code are needed. Additionally qbit works as intended, but in this case it's a bit unexpected.

Any opinions @fsnkty?
