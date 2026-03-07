From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Sat, 07 Mar 2026 00:28:48 +0000
Message-ID: <495303.c4014964892@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4014964892
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TLATER I understand your arguments and fears but I don't agree with the conclusion. I still see this contract as a good (small) step towards better secret management.

From a technical standpoint, I really don't see how codifying the permissions on the file path can ever hinder future initiatives to make secrets management better. We already rely on paths and codifying the permissions helps make the user experience better as explained in my previous comment.

With a huge project like nixpkgs, not all parts of the system can or should evolve in lockstep. It is necessary to accept a transition period where modules/services are updated one after the other. Agreeing on a common goal or implementation is nice though. So say we find a better solution some day, we'll create a PR like this one which updates one module and start from there. I don't see a way around this. This PR proposes something concrete we can use now while the better solution is still up in the air. It's a bit unfair to block it for fear of something without a concrete counterargument to it. (I'm not saying that in a dismissive manner, I'm glad you commented on this). Similarly, not all parts of nixpkgs are of the same quality and that's to be expected.

Note that the goal of contracts is to allow more interoperability between providers. I believe allowing the end user to choose between providers is very important. So should you be a proponent of systemd or not, I see a solution that interoperability between both as a good thing.

Maybe this contract should be renamed to "fileSecretsContract" or something like that. I never had the ambition to solve all issues related to secrets management with this. I don't see it as a bad thing to have an hypothetical second competing contract related to secrets for services that work in a different way if we see the necessity for one. There is already something alike for backup contracts which distinguish backing up files and streams (e.g. databases).

---

I think our dependence on paths to store secrets is pretty much immuable. Isn't systemd also using paths at some point even when using `ImportCredential`? Your snippet includes `environment.MYSECRET = "%d/mysecret";` and `Behind the scenes, sops simply grabs config.secrets.* that have matching names in secrets.yaml and places them in /run/credstore/` which all references paths. The [documentation](https://systemd.io/CREDENTIALS/) even says (emphasis mine):

> The ImportCredential= setting will search for the **source file** to read the credential from automatically. Primarily, these credentials are searched among the credentials passed into the system. **If not found there, they are searched in /etc/credstore/, /run/credstore/, /usr/lib/credstore/**.

It's paths all the way down.

One other issue to consider is if the upstream service relies on paths for secret, what can we do? Going through all such upstream services and create PRs to make them support another mechanism is a daunting task.

I don't see systemd change anytime soon and we shouldn't wait on all upstream services to update before making progress on our side.

---

I think what you want is to create a layer above all these paths shenanigans which is fair and would be nice.

My claim is what you're talking about will be a new layer on top of the current situation. And because it is above, this new layer will require to abstract over paths so having the path permission be encoded will help.

But again I have no idea what this new layer should look like. Especially if you consider that new layer should be a contract which allow interoperability with multiple providers. The way Vault and Systemd credentials work is very different and from a cursory read of the documentation I only see paths as the common denominator, for better or worse.
