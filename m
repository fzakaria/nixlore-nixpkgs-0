From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Develop a universal web service definition
Date: Mon, 31 Aug 2020 21:16:46 +0000
Message-ID: <22067.c684045033@nixpkgs.nixlore.dev>
In-Reply-To: <22067@nixpkgs.nixlore.dev>
References: <22067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22067#issuecomment-684045033
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is the [nixcloud](https://github.com/nixcloud/nixcloud-webservices) repository which may be very related to this issue. The Nixcloud project aims to deliver services in a very unified way behind a nginx reverse proxy which handles ssl, domain mapping. The configuration of services behind the proxy have been unified to allow for a rather simple configuration of services. There's also other stuff like helper variables for  DB/DB-user creation on first execution, etc.

Maybe some principles from this project might be integrated into Nixpkgs... I don't know exactly what a "universal web services definition" means to you but in my experience with Debian I liked to use an Nginx proxy and run web services with the developer given webserver config (which was often apache or some language specific minimal webserver). This abstraction let me handle the incoming connections "my way" while not having to translate configurations from other webservices.
I don't know if there are serious negative side effects of using a reverse proxy (e.g. higher resource usage) but if that's not the case then I would be in favour of something like this, as the nixcloud project is a great example showing that this approach can work. And even if you think that this idea is too "forceful" for nixpkgs I highly encourage you to check the project out! :smiley:
