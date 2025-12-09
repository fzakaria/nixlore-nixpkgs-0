From: "Faeranne" <Faeranne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp
Date: Tue, 09 Dec 2025 03:00:22 +0000
Message-ID: <465600.c3630000955@nixpkgs.nixlore.dev>
In-Reply-To: <465600@nixpkgs.nixlore.dev>
References: <465600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465600#issuecomment-3630000955
X-GitHub-Login: Faeranne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those recommending doing a flake update, remember that when it comes to `fetch` hashes, if it previously succeeded, it *won't* fail if the download file updates, as it won't attempt to download, instead using the previously cached version.  fixed-output derivations will use whatever is in the store under the hash if it already exists, even if it has never been used in that spot.

As an aside, it seems that Floorp is fairly regularly replacing builds on old version releases.  12.7.0 has been replaced 3 times since release 2 weeks ago, with the newest being 3 days ago, and 12.8.0 got replaced shortly after 12.8.1 came out.  I don't think fetching from their releases is a reasonable option if it's gonna keep breaking on a whim, especially in a way that is not always intuitive.
