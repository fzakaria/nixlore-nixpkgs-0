From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Fri, 23 Oct 2026 10:14:16 +0000
Message-ID: <576266.c6362597600@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6362597600
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mserajnik , slightly of topic
Since we are here deeply on fan in combination with the InfinityBook Pro AMD Gen10:
https://github.com/AaronErhardt/tuxedo-rs/commit/03e810ede483e432b542572673f23273a7921d8a

I needed to patch tuxedo-rs for this running currently on a flake build from source for this. Main problem i discovered back than was that this device has two fans and one is registered as cpu and one is registered as gpu fan, when not running tcc or tuxedo-rs. So when doing sustained load on just cpu, only one fan gets spun up to do the cooling load and the other one idles. MAybe also check on your side for that effect. With the linked change i was properly able to switch the device into overboost mode (65W TDP) and get propper sustained load with not too high temperatures. You can easily check with you hand if the airflow is present for both.
