From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Fails on eml files/processing emails
Date: Sat, 01 Nov 2025 13:18:03 +0000
Message-ID: <457509.c3476369648@nixpkgs.nixlore.dev>
In-Reply-To: <457509@nixpkgs.nixlore.dev>
References: <457509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457509#issuecomment-3476369648
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works just fine. I get the following file:
```
> file my.pdf
my.pdf: PDF document, version 1.4, 1 page(s)
```
If I run
```
curl -T burger.eml http://localhost:9998/tika --header "Accept: text/html" -o index.html
curl --request POST http://localhost:3000/forms/chromium/convert/html --form files=@index.html
 -v -o my.pdf
```
I also get a PDF that works just fine.

But uploading the same eml file to Paperless will give me

https://github.com/user-attachments/assets/25d99ce1-0a0f-4af0-9067-84bf7ac86973
