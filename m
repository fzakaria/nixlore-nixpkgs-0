From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.19.2 -> 0.20.0
Date: Wed, 08 Oct 2025 13:44:54 +0000
Message-ID: <449889.c3381623664@nixpkgs.nixlore.dev>
In-Reply-To: <449889@nixpkgs.nixlore.dev>
References: <449889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449889#issuecomment-3381623664
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Builds and tests great on my x86_64 linux machine as well:
> 
> ```
> machine: (finished: must succeed: gotosocial-admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm, in 0.54 seconds)
> machine: waiting for success: curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'
> machine # [   15.828234] gotosocial[881]: timestamp="08/10/2025 12:38:55.628" func=server.Start.Logger.func11.1 level=INFO latency=2.137981ms userAgent=curl/8.16.0 method=GET statusCode=200 uri=/nodeinfo/2.0 clientIP=127.0.0.1 requestID=000036e3tk3a40000010 msg="OK: wrote 207B"
> machine: (finished: waiting for success: curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$', in 0.03 seconds)
> (finished: run the VM test script, in 16.29 seconds)
> test script finished in 16.32s
> cleanup
> ```
> 
> @CherryKitten What are your thoughts on backporting to the current release? The release notes with the large status migration are giving me pause. Curious to hear what you think.
> 
> > The migrations in this release are quite long (can take several hours, even!), as we had to rethread the entire statuses table to handle the new way we cache status threads. Please plan downtime accordingly, hang in there, be patient, and don't be tempted to interrupt the migration process.

I think since the migrations run automatically with no interaction needed and just delay the first startup after updating, backporting should be fine imo? The "multiple hours" estimate might also be a pretty generous guess based on relatively low specs, not everyone will experience extremely long migration times (although i haven't personally tested this update, there have been cases in the past with warnings of very long migrations that didn't take *that* long for me)

gotosocial also defaults to showing a "maintenance in progress" page instead of just 404-ing while the migrations run, so i think it is unlikely that people will accidentally cancel the migrations because they think their instance didn't start up properly
