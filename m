From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: fix build with GCC 15
Date: Sat, 14 Feb 2026 12:21:40 +0000
Message-ID: <490266.c3901816184@nixpkgs.nixlore.dev>
In-Reply-To: <490266@nixpkgs.nixlore.dev>
References: <490266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490266#issuecomment-3901816184
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bot check is failing:

```shell
[4](https://github.com/NixOS/nixpkgs/actions/runs/22016954786/job/63620192647?pr=490266#step:6:45)
Error: Labeling #490266 failed.
Notice: Processed 1 PRs, 0 Issues, made 18 API requests and downloaded 1 artifacts.
    at handle (/home/runner/work/nixpkgs/nixpkgs/ci/github-script/bot.js:666:13)
    at async /home/runner/work/nixpkgs/nixpkgs/ci/github-script/bot.js:679:7
    at async module.exports (/home/runner/work/nixpkgs/nixpkgs/ci/github-script/withRateLimit.js:56:5)
    at async module.exports (/home/runner/work/nixpkgs/nixpkgs/ci/github-script/bot.js:677:3) {
  [cause]: RequestError [HttpError]: Reviews may only be requested from collaborators. One or more of the users or teams you specified is not a collaborator of the NixOS/nixpkgs repository.
      at /home/runner/work/_actions/actions/github-script/ed597411d8f924073f98dfc5c65a23a2325f34cd/dist/index.js:9537:21
      at process.processTicksAndRejections (node:internal/process/task_queues:103:5)
      at async requestWithGraphqlErrorHandling (/home/runner/work/_actions/actions/github-script/ed597411d8f924073f98dfc5c65a23a2325f34cd/dist/index.js:9276:20)
      at async Job.doExecute (/home/runner/work/_actions/actions/github-script/ed597411d8f924073f98dfc5c65a23a2325f34cd/dist/index.js:10275:18) {
    status: 422,
    response: {
      url: 'https://api.github.com/repos/NixOS/nixpkgs/pulls/490266/requested_reviewers',
      status: 422,
      headers: [Object],
      data: [Object]
    },
    request: {
      method: 'POST',
      url: 'https://api.github.com/repos/NixOS/nixpkgs/pulls/490266/requested_reviewers',
      headers: [Object],
      body: '{"reviewers":["pleshevskiy"],"team_reviewers":[]}',
      request: [Object]
    }
  }
}
```

@pleshevskiy cannot be added as reviewer of this PR.

Looks like this issue already happened here: https://github.com/NixOS/nixpkgs/pull/370456#issuecomment-2570440348

Maybe this user enabled Code review limits for NixOS or enabled temporary interaction limits.
