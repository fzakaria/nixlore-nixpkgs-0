From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.fetchtorrent.{http,magnet}-link-rqbit
Date: Sat, 09 Aug 2025 10:43:12 +0000
Message-ID: <432001.c3170592739@nixpkgs.nixlore.dev>
In-Reply-To: <432001@nixpkgs.nixlore.dev>
References: <432001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432001#issuecomment-3170592739
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems best to disable or fix the rqbit variant sooner rather than later, so that fewer users accidentally pin the wrong hash in their FOD expressions. The fix will have to be a "breaking fix" for those who have recorded the wrong hash.
> 
> What's a good fix? I suppose the script for rqbit could flatten one directory in $out? Or maybe something could be done with a flag?

Agreed. I'm not sure what the best fix is here, as any fix could end up breaking things for people who either relied on the old or the new behaviour.

That said, I think `fetchtorrent` isn't widely used (it's not used within Nixpkgs itself at all other than in tests, and a quick search didn't find any other public repositories using it either). I expect there are even fewer people using the rqbit backend, and I wouldn't be particularly surprised if there are none at all. 

That means while any fix here would be a breaking fix, I don't have a good sense of what fix is best to make.

Options I can see:

- Just record that the current behaviour is correct: using the default transmission backend will download the torrent to `$out`, and using the rqbit backend will download the torrent to a subdirectory of `$out`. 
- Revert to the previous behaviour by adding an extra step of flattening the download if the rqbit backend is in use.
- Either of the above, but with a flag to change to the other option.

Which of these is best largely depends on what usage is currently most common, which &ndash; unless someone who's actively using this fetcher comes and tells us &ndash; I think we have no information to go on.

On that basis, I'm tempted to add a new `flatten` argument to `fetchtorrent` with the following behaviour:

Backend      | flatten = null (default)     | flatten = false | flatten = true
-------------|------------------------------|-----------------|----------------
transmission | no change                    | error           | no change
rqbit        | flatten + evaluation warning | no change       | flatten

That should mean anyone who is currently relying on either of the possible rqbit behaviours will get a warning and the chance to explicitly determine which behaviour they want.
