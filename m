From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Fails on eml files/processing emails
Date: Sat, 01 Nov 2025 13:31:34 +0000
Message-ID: <457509.c3476379591@nixpkgs.nixlore.dev>
In-Reply-To: <457509@nixpkgs.nixlore.dev>
References: <457509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457509#issuecomment-3476379591
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to intercept a request in tcpdump, and inspecting it I could see the options.

https://github.com/user-attachments/assets/bc87e703-5c7f-4434-8ed6-01c7d4a36e78

If I add `pdfa` as a option to my curl request, it fails the same way.
```
> curl --request POST http://localhost:3000/forms/chromium/convert/html --form files=@index.html
 -v -F pdfa="PDF/A-2b"
Note: Unnecessary use of -X or --request, POST is already inferred.
* Host localhost:3000 was resolved.
* IPv6: ::1
* IPv4: 127.0.0.1
*   Trying [::1]:3000...
* Established connection to localhost (::1 port 3000) from ::1 port 47708
* using HTTP/1.x
> POST /forms/chromium/convert/html HTTP/1.1
> Host: localhost:3000
> User-Agent: curl/8.16.0
> Accept: */*
> Content-Length: 14829
> Content-Type: multipart/form-data; boundary=------------------------CqcmdHFsF1Ev9G4VvdDYWV
>
* upload completely sent off: 14829 bytes
< HTTP/1.1 500 Internal Server Error
< Content-Type: text/plain; charset=UTF-8
< Gotenberg-Trace: b5642c4e-3731-447a-84e8-241f5213de93
< Date: Sat, 01 Nov 2025 13:31:20 GMT
< Content-Length: 21
<
* Connection #0 to host localhost:3000 left intact
Internal Server Error
```
