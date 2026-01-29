From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Thu, 29 Jan 2026 15:13:10 +0000
Message-ID: <483584.c3818320636@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3818320636
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only have non-root access to the nix-community darwin builder, so I have limited debugging tools.

I did find that it crashes during this part of `swift::performFrontend`.
```
  // Make an array of PrettyStackTrace objects to dump the configuration files
  // we used to parse the arguments. These are RAII objects, so they and the
  // buffers they refer to must be kept alive in order to be useful. (That is,
  // we want them to be alive for the entire rest of performFrontend.)
  //
  // This can't be a SmallVector or similar because PrettyStackTraces can't be
  // moved (or copied)...and it can't be an array of non-optionals because
  // PrettyStackTraces can't be default-constructed. So we end up with a
  // dynamically-sized array of optional PrettyStackTraces, which get
  // initialized by iterating over the buffers we collected above.
  auto configurationFileStackTraces =
      std::make_unique<llvm::Optional<PrettyStackTraceFileContents>[]>(
          configurationFileBuffers.size());
  for_each(configurationFileBuffers.begin(), configurationFileBuffers.end(),
           &configurationFileStackTraces[0],
           [](const std::unique_ptr<llvm::MemoryBuffer> &buffer,
              llvm::Optional<PrettyStackTraceFileContents> &trace) {
             trace.emplace(*buffer);
           });
```
When I remove that I get:
```
<unknown>:0: error: unable to load standard library for target 'aarch64-apple-macosx15.0'
```
I think there's a hardening related crash (probably a bug in swift) that's happening when it tries to write an error.

I don't know for sure that the 'standard library' error is the same thing breaking regular builds.  I'll have to try patching this block out in a real build.
