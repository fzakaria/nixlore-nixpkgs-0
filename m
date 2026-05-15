From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add option to filter log output for specific systemd units
Date: Fri, 15 May 2026 07:21:33 +0000
Message-ID: <509655.c4457835929@nixpkgs.nixlore.dev>
In-Reply-To: <509655@nixpkgs.nixlore.dev>
References: <509655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509655#issuecomment-4457835929
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my point is that I don't see the value of this feature for downstream use-cases.

Yes thats fair. There are use cases where log filtering is not desirable. This is why its an optional feature. Just because there exist use cases where you dont want to use it, it does not mean that we have to burden everyone with all log output all the time. For my use cases and inside of nixpkgs I do see a lot of value. Every user can decide on their own if its beneficial for them or not.

> When a downstream application updates its nixpkgs input and you get a major update of e.g. postgresql, you potentially need to adapt the configuration.

Yes. Currently, the error message for this would be buried somewhere deep in the log flood. With log filtering you have a chance to make this error more visible and the risk to swallow it completely.

> As the person doing such maintenance tasks in a downstream application, I do want to see these kinds of issues as well.

Thats fair, then you can either

1. Disable the log filtering for the moment when you are bumping nixpkgs and re-enable it afterwards.
2. Not use this feature at all.

I have been maintaining downstream tests like this for years and never ran into this problem. Devs dont make breaking changes to their applications configuration format lightly. Its a rare problem. Sometimes the maintainers of the nixos module will even cover for a smooth transition with some additional logic in the module and deprecation warnings. If you have a nixos test where changes to the configuration format often cause problems, then dont use log filtering from this PR or include the log output from the breaking executable(s) in your filtering.

> but I think this can be valuable for a whole lot of services actually.

I agree, as I said before, I would love to see support for systemd event based filtering. However, I think it serves a different use case than content based filtering, e.g. with event based filtering I can cut off the big kernel prolog at the start but may still receive a lot of undesired output in the middle of my test. Its a different thing for a different use case. If event based filtering works better for your use cases, I am happy to support a dedicated PR for it.

> perhaps deny-listing services to log instead of allow-listing (to be clear, I'm brainstorming, I haven't thought this out deeply)

I am happy to add blacklisting systemd services in addition to whitelisting. My initial implementation actually had that but then I removed it to make this PR more minimal. I dont see a reason to **only** support blacklisting however. I want to empower users of the test driver. I do not want to make any paternalistic decisions to limit their power. I do not know all use cases and therefore do not feel qualified to make these decisions. Let me know if having blacklisting would tip you more in favor of this PR @ma27 then I will add it.

> how do you think the situation is with the container backend?

I have not looked at containers yet. The log flood may be less of a problem there. To keep the interface of the test driver uniform I would still support the same log filtering options for both backends. We could even check that the full filtered log output is bit identical on both backends (only for tests where the backend does not matter). This allows you to switch backends seamlessly even if you have further tooling that depends on the test output to e.g. parse it.
