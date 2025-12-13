From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Sat, 13 Dec 2025 01:51:25 +0000
Message-ID: <457987.c3648730756@nixpkgs.nixlore.dev>
In-Reply-To: <457987@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#issuecomment-3648730756
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hows the coverage of encoding.xml here? if the coverage is complete that's awesome.

Not complete. I really only focused on the options that are a little more complex in the handling. I can make a commit that adds complete coverage though.

> what was the workload for doing this like? are other dashboard configuration sections similar to this? greater coverage like this would be really cool to see. (may have a go at it myself if you're busy or otherwise)


Basically you have to do this to setup a user account:
```
machineWithTranscoding.wait_until_succeeds(api_get("/Startup/Configuration"))
machineWithTranscoding.succeed(api_get("/Startup/FirstUser"))
machineWithTranscoding.succeed(api_post("/Startup/Complete"))
auth_result = json.loads(machineWithTranscoding.succeed(
        api_post("/Users/AuthenticateByName", "${payloads.auth}")
))
token = auth_result["AccessToken"]
```

From there, you get an token that can be used for further api calls.

There is then this path you can pull:
```
config = json.loads(machineWithTranscoding.succeed(api_get_with_token("/System/Configuration/encoding")))
```

There are similar api endpoints for other tabs in the configuration menu. But you basically get a complete json object with all of the options.
which can be indexed and values read. There are other endpoints for the other sections.

So in the future we can add more tests for further options added to the module. I can probably abstract out this a little and make helper methods.
