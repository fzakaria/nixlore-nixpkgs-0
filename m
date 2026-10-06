From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: assertion is too restrictive (especially since `entryManagement.migrations`)
Date: Tue, 06 Oct 2026 16:56:21 +0000
Message-ID: <570809.c6021209288@nixpkgs.nixlore.dev>
In-Reply-To: <570809@nixpkgs.nixlore.dev>
References: <570809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570809#issuecomment-6021209288
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be curious to know the gaps. Outside of populating passwords, which will never be accepted as upstream supported, what else is missing?

The most notable difference is in how groups and their members are managed. In `kanidm-provision`, with the `overwriteMembers=false` option, you can ensure that members are added without overwriting existing ones. In entry management, there is no such option. This becomes very troublesome when you want to create a group with ""dynamic"" users, because if one day you need to add a non-dynamic user to the member list, Kanidm will reapply the migration, which will completely overwrite the group’s members.
To avoid this, you’d have to create a subgroup like `<name>-dynamic` and put the dynamically added users in there. So basically, you’d end up with duplicate versions of all groups: `<name>` and `<name>-dynamic`.

> I don't like patching upstream the way the provisioning patches do, which is part of my dislike of kanidm-provision.

Secret management (specifically for OAuth) isn't great in `kanidm-provision`, but it's really convenient to be able to declare application secrets so that other services can use them. Configurations become more repeatable. So yes, there’s the option for `kanidm-provision` to write the secret to a file, in which case other services would just have to read that file (and so it would need to be started after Kanidm), but that becomes more complex and less common since many people already use `sops-nix` or similar tools.
Having spoken with the Kanidm developers on their Matrix channel, they’ve even considered a way to define secrets in entry management (without directly storing the secret in plain text).
