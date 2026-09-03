From: "ttrssreal" <ttrssreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/firefly-iii: booleans in `settings` will sometimes break firefly iii
Date: Thu, 03 Sep 2026 06:16:11 +0000
Message-ID: <559385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559385
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Setting `VERIFY_TLS_SECURITY = true;` in `settings` will break the data importer. `VERIFY_TLS_SECURITY=1` will get used in the config and guzzle will treat `1` as a certificate path. This behavior should probably be documented at the least.
```
The importer could not connect to Firefly III. Please remedy the error below first, and check out the documentation if necessary.

A "500"-error occurred inside the data importer while trying to check the connection to Firefly III. Sorry about that. Please follow the link to the documentation and consult the log files to see what happened. Sorry about this!
```

### Steps to reproduce

Set `VERIFY_TLS_SECURITY = true;` in the data importer settings

### Expected behaviour

For firefly not to 500.

### Screenshots

_No response_

### Relevant log output

```console
[2026-09-03 16:33:07] local.ERROR: SSL CA bundle not found: 1 {"exception":"[object] (InvalidArgumentException(code: 0): SSL CA bundle not found: 1 at /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Handler/CurlFactory.php:451)
[stacktrace]
#0 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Handler/CurlFactory.php(70): GuzzleHttp\\Handler\\CurlFactory->applyHandlerOptions()
#1 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Handler/CurlHandler.php(43): GuzzleHttp\\Handler\\CurlFactory->create()
#2 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Handler/Proxy.php(28): GuzzleHttp\\Handler\\CurlHandler->__invoke()
#3 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Handler/Proxy.php(48): GuzzleHttp\\Handler\\Proxy::{closure:GuzzleHttp\\Handler\\Proxy::wrapSync():27}()
#4 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/PrepareBodyMiddleware.php(35): GuzzleHttp\\Handler\\Proxy::{closure:GuzzleHttp\\Handler\\Proxy::wrapStreaming():47}()
#5 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Middleware.php(31): GuzzleHttp\\PrepareBodyMiddleware->__invoke()
#6 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/RedirectMiddleware.php(71): GuzzleHttp\\Middleware::{closure:{closure:GuzzleHttp\\Middleware::cookies():28}:29}()
#7 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Middleware.php(63): GuzzleHttp\\RedirectMiddleware->__invoke()
#8 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/HandlerStack.php(75): GuzzleHttp\\Middleware::{closure:{closure:GuzzleHttp\\Middleware::httpErrors():60}:61}()
#9 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Client.php(333): GuzzleHttp\\HandlerStack->__invoke()
#10 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Client.php(169): GuzzleHttp\\Client->transfer()
#11 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/guzzlehttp/guzzle/src/Client.php(189): GuzzleHttp\\Client->requestAsync()
#12 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/firefly-iii/api-support-classes/src/Request/Request.php(225): GuzzleHttp\\Client->request()
#13 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/firefly-iii/api-support-classes/src/Request/SystemInformationRequest.php(58): GrumpyDictator\\FFIIIApiSupport\\Request\\Request->authenticatedGet()
#14 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/app/Api/Controllers/Connection/IndexController.php(68): GrumpyDictator\\FFIIIApiSupport\\Request\\SystemInformationRequest->get()
#15 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): App\\Api\\Controllers\\Connection\\IndexController->validateConnection()
#16 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction()
#17 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Route.php(269): Illuminate\\Routing\\ControllerDispatcher->dispatch()
#18 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Route.php(215): Illuminate\\Routing\\Route->runController()
#19 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#20 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->{closure:Illuminate\\Routing\\Router::runRouteWithinStack():821}()
#21 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(52): Illuminate\\Pipeline\\Pipeline->{closure:Illuminate\\Pipeline\\Pipeline::prepareDestination():178}()
#22 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle()
#23 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Middleware/ThrottleRequests.php(168): Illuminate\\Pipeline\\Pipeline->{closure:{closure:Illuminate\\Pipeline\\Pipeline::carry():194}:195}()
#24 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Middleware/ThrottleRequests.php(93): Illuminate\\Routing\\Middleware\\ThrottleRequests->handleRequest()
#25 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\ThrottleRequests->handle()
#26 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->{closure:{closure:Illuminate\\Pipeline\\Pipeline::carry():194}:195}()
#27 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then()
#28 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack()
#29 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute()
#30 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Routing/Router.php(753): Illuminate\\Routing\\Router->dispatchToRoute()
#31 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): Illuminate\\Routing\\Router->dispatch()
#32 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->{closure:Illuminate\\Foundation\\Http\\Kernel::dispatchToRouter():197}()
#33 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->{closure:Illuminate\\Pipeline\\Pipeline::prepareDestination():178}()
#34 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest()
#35 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle()
#36 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->{closure:{closure:Illuminate\\Pipeline\\Pipeline::carry():194}:195}()
#37 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/ConvertEmptyStringsToNull.php(31): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle()
#38 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\ConvertEmptyStringsToNull->handle()
#39 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->{closure:{closure:Illuminate\\Pipeline\\Pipeline::carry():194}:195}()
#40 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle()
#41 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle()
#42 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->{closure:{closure:Illuminate\\Pipeline\\Pipeline::carry():194}:195}()
#43 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle()
#44 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->{closure:{closure:Illuminate\\Pipeline\\Pipeline::carry():194}:195}()
#45 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle()
#46 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(74): Illuminate\\Pipeline\\Pipeline->{closure:{closure:Illuminate\\Pipeline\\Pipeline::carry():194}:195}()
#47 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle()
#48 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->{closure:{closure:Illuminate\\Pipeline\\Pipeline::carry():194}:195}()
#49 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle()
#50 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->{closure:{closure:Illuminate\\Pipeline\\Pipeline::carry():194}:195}()
#51 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then()
#52 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter()
#53 /nix/store/w06r33wpw1c8hnrcsjgrjv1w51adlmig-firefly-iii-data-importer-2.3.2/public/index.php(78): Illuminate\\Foundation\\Http\\Kernel->handle()
#54 {main}
```

### Additional context

This effects the data importer module but likely also effects the firefly module for certain settings.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/yrjlh4g9bijw61x2kkrirshh5kzjabrr-nixos-25.05.812554.6faeb062ee4c/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559385
