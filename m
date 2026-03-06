From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Fri, 06 Mar 2026 01:24:36 +0000
Message-ID: <484423.c4008886270@nixpkgs.nixlore.dev>
In-Reply-To: <484423@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#issuecomment-4008886270
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar The changes should now handle all lockfile versions, as I moved the check to a different place. Let me know if you believe I should filter the packages out even earlier.

Also added two tests, and ran all the other tests to verify that the hashes didn't change.

I couldn't avoid requiring `makeCacheWritable`, but I think that is fine in this case. The alternative is to grab the dependencies when handling the lockfile, which would require them to be present (might not always be the case as the only input to `prefetch-npm-deps` is the lockfile, not the entire package)
