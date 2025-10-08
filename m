From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.19.2 -> 0.20.0
Date: Wed, 08 Oct 2025 13:35:03 +0000
Message-ID: <449889.r3314855006@nixpkgs.nixlore.dev>
In-Reply-To: <449889@nixpkgs.nixlore.dev>
References: <449889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449889#pullrequestreview-3314855006
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Builds and tests great on my x86_64 linux machine as well:

```
machine: (finished: must succeed: gotosocial-admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm, in 0.54 seconds)
machine: waiting for success: curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'
machine # [   15.828234] gotosocial[881]: timestamp="08/10/2025 12:38:55.628" func=server.Start.Logger.func11.1 level=INFO latency=2.137981ms userAgent=curl/8.16.0 method=GET statusCode=200 uri=/nodeinfo/2.0 clientIP=127.0.0.1 requestID=000036e3tk3a40000010 msg="OK: wrote 207B"
machine: (finished: waiting for success: curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$', in 0.03 seconds)
(finished: run the VM test script, in 16.29 seconds)
test script finished in 16.32s
cleanup
```

@CherryKitten What are your thoughts on backporting to the current release? The release notes with the large status migration are giving me pause. Curious to hear what you think.

> The migrations in this release are quite long (can take several hours, even!), as we had to rethread the entire statuses table to handle the new way we cache status threads. Please plan downtime accordingly, hang in there, be patient, and don't be tempted to interrupt the migration process.

Reviewed-by: blakesmith <blakesmith@users.noreply.github.com>
