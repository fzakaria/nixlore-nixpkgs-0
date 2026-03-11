From: "averagelevel" <averagelevel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sing-box: `services.sing-box.package` tight coupling with service itself may break service functionality
Date: Wed, 11 Mar 2026 07:49:11 +0000
Message-ID: <498735.c4037184368@nixpkgs.nixlore.dev>
In-Reply-To: <498735@nixpkgs.nixlore.dev>
References: <498735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498735#issuecomment-4037184368
X-GitHub-Login: averagelevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's a good idea to duplicate as it will require us to sync whenever upstream changes service definition. If you have special use cases I think it may be better for you to define the service yourselves.

This should be considered a trade-off; if maintainers need to worry more, users will worry less, and vice versa.

Furthermore, I don't think it's appropriate to include a trap named `package` in the options; currently, the option description doesn't contain any information about this issue.

If you find my proposed solution unacceptable, perhaps you could compare the user-provided package with the default package. If they differ, then it's assumed the user is changing the package, and a warning message should be printed to inform the user of what happened. The module should either abandon its configuration or only perform configurations unrelated to the package, instead of silently doing the wrong thing.
