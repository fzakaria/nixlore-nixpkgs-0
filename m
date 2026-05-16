From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sat, 16 May 2026 04:01:08 +0000
Message-ID: <520522.rc3251985212@nixpkgs.nixlore.dev>
In-Reply-To: <520522.rc3251611092@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.rc3251611092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3251985212
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviewed.yml b/.github/workflows/reviewed.yml
> @@ -15,3 +15,31 @@ jobs:
>      runs-on: ubuntu-slim
>      steps:
>        - run: echo This is a no-op only used as a trigger for workflow_run.
> +
> +  # Hand off the event metadata to reviewed.yml workflow, which runs in the
> +  # privileged workflow_run context. (Cannot "write" from `pull_request_review` event)

Yes, valid concern. This could allow manipulation of the privileged workflow's behavior. Let me come up with a fix. Marking as draft for now.
