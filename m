From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: limit cutoff to max 1 day
Date: Mon, 21 Jul 2025 06:07:50 +0000
Message-ID: <426946.c3095337314@nixpkgs.nixlore.dev>
In-Reply-To: <426946@nixpkgs.nixlore.dev>
References: <426946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426946#issuecomment-3095337314
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`created_at` is exactly what we think it is. It was just that the API returned a very different workflow run. That's in this piece of code:

```
      const lastRun = (
        await github.rest.actions.listWorkflowRuns({
          ...context.repo,
          workflow_id: 'labels.yml',
          event: 'schedule',
          status: 'success',
          exclude_pull_requests: true,
          per_page: 1,
        })
      ).data.workflow_runs[0]
```

It's that `[0]` thing again.. for a result that we can't sort, the API doesn't allow it.

The API has returned the latest workflow run in 1000s of cases, except once, where it returned something a month old. I'd say that this happened because of some error on the github side, I assume they *do* have some kind of ordering by `created_at`, but maybe, for some reason, the service answering the API call at this stage didn't have access to the full dataset or so?
