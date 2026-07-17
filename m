From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawarich: 1.9.2 -> 1.10.1
Date: Fri, 17 Jul 2026 11:37:34 +0000
Message-ID: <542171.c5002853636@nixpkgs.nixlore.dev>
In-Reply-To: <542171@nixpkgs.nixlore.dev>
References: <542171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542171#issuecomment-5002853636
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Regarding BACKGROUND_PROCESSING_CONCURRENCY: Would be equivalent to changing our default for `sidekiqThreads` to 3 if I understand correctly. Then I'd probably pick that change up, yes.

Seems like it is, go ahead and change it.

> * I think we never set WEB_CONCURRENCY in the NixOS module, right? It appears to be a custom Dawarich environment variable picked up here: [Freika/dawarich@`ccaf280`/config/puma.rb#L34](https://github.com/Freika/dawarich/blob/ccaf280ed1a7871e4282e3957a9f56bc1764a2dd/config/puma.rb#L34)
> In that case I'd probably just leave it as is for now.

Hmm, I agree just because I think 1 is too low and the default of 2 probably doesn't hurt much. Let's keep it as-is.

> Also, I just realized we should probably sync the sidekiq job type list in the module to this list- or is there any reason not to do that? [Freika/dawarich@`ccaf280`/config/sidekiq.yml](https://github.com/Freika/dawarich/blob/ccaf280ed1a7871e4282e3957a9f56bc1764a2dd/config/sidekiq.yml)

Yeah, go ahead and sync it. If you have suggestions on how to handle this better I'd appreciate it, would there be a way to get the update script to update this list automatically?
