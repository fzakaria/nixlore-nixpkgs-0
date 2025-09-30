From: "Bekreth" <Bekreth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replaced boost::asio::io_service with boost::asio::io_context
Date: Tue, 30 Sep 2025 22:02:45 +0000
Message-ID: <447592.rc2392928153@nixpkgs.nixlore.dev>
In-Reply-To: <447592.patch.b79efdffe228@nixpkgs.nixlore.dev>
References: <447592@nixpkgs.nixlore.dev> <447592.patch.b79efdffe228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447592#discussion_r2392928153
X-GitHub-Login: Bekreth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/msp430/mspds/boost.patch b/pkgs/development/misc/msp430/mspds/boost.patch
> @@ -0,0 +1,131 @@
> [...]
> +
> + bool UsbCdcIoChannel::close()
> +@@ -542,7 +542,7 @@ size_t UsbCdcIoChannel::read(HalResponse& resp)
> +
> + 	boost::system::error_code ec;
> +
> +-	while (ioService->run_one(ec))
> ++	while (ioContext->run_one())

Per boost documentation (https://www.boost.org/doc/libs/1_70_0/doc/html/boost_asio/reference/io_context/run.html) the non-error_code overload should be preferred
