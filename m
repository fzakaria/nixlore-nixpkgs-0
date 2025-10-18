From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Sat, 18 Oct 2025 17:59:26 +0000
Message-ID: <453273.c3418704499@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-3418704499
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the efforts; one thing to consider though is that while all versions come with the FIPS provider, only a selected sample of OpenSSL versions are actually FIPS certified, with the latest being version 3.1.2. The latest entry about that is at https://openssl-library.org/post/2025-03-11-fips-140-3/, if you look at https://openssl-library.org/source/ there is a dedicated section for FIPS certified versions. So if you're building with just enableFIPS, you're not actually compliant. While I don't think this option should ensure all that automatically, I think a warning during evaluation would help in case the version isn't actually certified.
