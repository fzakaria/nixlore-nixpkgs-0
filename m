From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Sat, 03 Oct 2026 21:43:47 +0000
Message-ID: <534652.rc4174983303@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r4174983303
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.ts b/ci/github-script/stale-conflict.ts
> @@ -0,0 +1,228 @@
> [...]
> +  log: LogFn
> +  dry: boolean
> +  item: StaleItem
> +  events: TimelineEvent[]
> +}) {
> +  // Best-effort bookkeeping: a 404 on removal just means the label is already
> +  // gone, which is the state we wanted anyway.
> +  async function setLabel(name: string, present: boolean): Promise<void> {

Nit: I'd rather name it `action`, seems more readable
```suggestion
  async function setLabel(name: string, action: "add" | "remove"): Promise<void> {
```
And switch the argument places, so it would read `setLabel("add", NUDGE_LABEL)`
```suggestion
  async function setLabel(action: "add" | "remove", name: string): Promise<void> {
```
Or even rename the function (`editLabel("add", NUDGE_LABEL)`)?
```suggestion
  async function editLabel(action: "add" | "remove", name: string): Promise<void> {
```
