From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qq: Can't login after in-application update
Date: Thu, 04 Dec 2025 02:11:31 +0000
Message-ID: <467454.c3609676376@nixpkgs.nixlore.dev>
In-Reply-To: <467454@nixpkgs.nixlore.dev>
References: <467454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467454#issuecomment-3609676376
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that QQ will read the `~/.config/QQ/versions/config.json` configuration to apply automatic updates, a bold idea is to set it as a read-only file to prevent QQ from modifying it.

The typical configuration is as follows,
```json
{
  "baseVersion": "<version>-<buildId>",
  "curVersion": "<version>-<buildId>",
  "prevVersion": "<version>-<buildId>",
  "onErrorVersions": [],
  "buildId": "<buildId>",
  "unzipRetryCount": 0,
  "notarized": false,
  "retryTimes": 0,
  "readyVersion": "",
  "readyInstaller": ""
}
```
`buildId` can be obtained from `package.json`
