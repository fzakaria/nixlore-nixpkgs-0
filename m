From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roundcube: skin css is not compiled
Date: Mon, 19 Oct 2026 07:43:17 +0000
Message-ID: <573585.c6262250851@nixpkgs.nixlore.dev>
In-Reply-To: <573585@nixpkgs.nixlore.dev>
References: <573585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573585#issuecomment-6262250851
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, absolutely. This is with the normal `services.roundcube`, `services.nginx`, and `services.postgresql`. Nothing overly exotic. But without the workaround, even loading the login page in a browser is issuing fetches for `/static.php/skins/elastic/styles/styles.css` which just doesn't exist on the server. Do you not see the same?

For me, the login page html, as it gets to the browser, has:
```html
	<meta name="viewport" content="width=device-width, initial-scale=1.0, shrink-to-fit=no, maximum-scale=1.0"><meta name="theme-color" content="#f4f4f4"><meta name="msapplication-navbutton-color" content="#f4f4f4">
	<link rel="shortcut icon" href="static.php/skins/elastic/images/favicon.ico">
	<link rel="stylesheet" href="static.php/skins/elastic/deps/bootstrap.min.css">
	
		<link rel="stylesheet" href="static.php/skins/elastic/styles/styles.css">
```
