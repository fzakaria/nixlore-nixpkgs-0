From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: Label failed backports
Date: Thu, 07 May 2026 19:03:00 +0000
Message-ID: <517744.rc3204018499@nixpkgs.nixlore.dev>
In-Reply-To: <517744.rc3203614290@nixpkgs.nixlore.dev>
References: <517744@nixpkgs.nixlore.dev> <517744.rc3203614290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517744#discussion_r3204018499
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -82,3 +82,16 @@ jobs:
>                issue_number: context.payload.pull_request.number,
>                labels: [ '8.has: port to stable' ]
>              })
> +
> +      - name: "Add 'has: failed backport' label"
> +        if: steps.backport.outputs.was_successful == 'false'

Note that while it feels like this is an opposite, it's not.
```
        if: steps.backport.outputs.created_pull_numbers != ''
        if: steps.backport.outputs.was_successful == 'false'
```
Quoting from the [action's doc](https://github.com/korthout/backport-action#outputs) (emphasis my own):

> `created_pull_numbers`: Space-separated list containing the identifying number of **each created pull request**. Or empty when the action created no pull requests.
>
> `was_successful`: Whether or not the changes could be backported successfully to **all** targets.

Both situations ***can*** happen at once, and we're likely to see it in a few weeks' time. During the overlap between two releases, a backport may be made successfully to `current_stable`, but fail on `previous_stable`. In this situation both labels should exist, since it *has* done a backport to (a) stable branch, while *also having* failed (to) backport to (another) stable branch.

With that said, I can still make it run in a single step, but I'll add a final note that using the conditional within the action ends-up being nicely shown in the job's steps:

https://github.com/user-attachments/assets/92273f57-d27a-47ad-823a-0d11c8113a38

So for what it's worth, as much as it feels weird to duplicate code, in this specific case I'm not sure it's outright better. I guess that'll be up to the stakeholders in maintaining the GitHub actions to decide.
