From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider auditing pushes to PR branches in CI
Date: Mon, 27 Apr 2026 07:12:03 +0000
Message-ID: <513833.c4324951391@nixpkgs.nixlore.dev>
In-Reply-To: <513833@nixpkgs.nixlore.dev>
References: <513833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513833#issuecomment-4324951391
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I'm aware this isn't feasible: there isn't a good way (that I know of) to get the PR from a merge queue event.

I have this snippet stashed:

```javascript
const queue = (
  await github.graphql(
    `query ($owner:String!, $repo:String!, $branch:String!) {
      repository (owner: $owner, name: $repo) {
        mergeQueue (branch: $branch) {
          entries (first: 100) { nodes {
            headCommit { oid },
            baseCommit { oid },
            pullRequest { number, headRefOid }
          }}
        }
      }
    }`,
    {
      ...context.repo,
      branch: context.payload.merge_group.base_ref.replace(/^refs\/heads\//, ''),
    },
  )
).repository.mergeQueue.entries.nodes.map(
  ({ headCommit, baseCommit, pullRequest }) => ({
    target_sha: baseCommit.oid,
    merged_sha: headCommit.oid,
    head_sha: pull_request.headRefOid,
    pull_number: pullRequest.number,
  }),
)

// If we're running in a pull_request context via the Test workflow,
// we will not find a queue entry - we're not in the queue, yet, after all.
const current = queue.find(({ target_sha }) => target_sha === context.payload.merge_group.head_sha) ?? {}
```

I'm not sure whether I tested this already, but it should be possible to go merge queue event -> merge queue item -> pull request this way.
