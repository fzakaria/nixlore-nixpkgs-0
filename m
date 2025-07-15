From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scrapy
Date: Tue, 15 Jul 2025 09:34:54 +0000
Message-ID: <425363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425363
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
nix-shell -p python313Packages.scrapy
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: scrapy
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/test_proxy_connect.py --ignore-glob=tests/test_utils_display.py --ignore-glob=tests/test_command_check.py --ignore-glob=docs -k not\ \(AnonymousFTPTestCase\)\ and\ not\ \(FTPFeedStorageTest\)\ and\ not\ \(FeedExportTest\)\ and\ not\ \(test_custom_asyncio_loop_enabled_true\)\ and\ not\ \(test_custom_loop_asyncio\)\ and\ not\ \(test_custom_loop_asyncio_deferred_signal\)\ and\ not\ \(FileFeedStoragePreFeedOptionsTest\)\ and\ not\ \(test_persist\)\ and\ not\ \(test_timeout_download_from_spider_nodata_rcvd\)\ and\ not\ \(test_timeout_download_from_spider_server_hangs\)\ and\ not\ \(test_unbounded_response\)\ and\ not\ \(CookiesMiddlewareTest\)\ and\ not\ \(test_start_requests_laziness\) --numprocesses=4
============================= test session starts ==============================
platform linux -- Python 3.13.5, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
configfile: pytest.ini
plugins: xdist-3.6.1
4 workers [3174 items] m
s.sssss.sssss..ss.s.ss.ssss.s.s.sss.ss.sss.ss.sssss.sssssss.ssssss.sssss [  2%]
ss.ssssss.ssssssss.ssssssssss.sss....................................... [  4%]
.......F............ssss..........s...................F...F....s........ [  6%]
...........F...................F........................................ [  9%]
......ssssssssssssssssssssssss.sssssssssss.sss.sss.ssssssssssssssss..... [ 11%]
........................................................................ [ 13%]
..........................................sssssssssss........x.......... [ 15%]
.................................................................s..ss.. [ 18%]
s.s....ss..ss..ss..s........s............s.............................. [ 20%]
........................................................................ [ 22%]
........................................................................ [ 24%]
........................................................................ [ 27%]
.....................................sssssssssssssssssss............s... [ 29%]
...........................F............................................ [ 31%]
........................................................................ [ 34%]
........................................................................ [ 36%]
........................................................................ [ 38%]
........................................................................ [ 40%]
........................................................................ [ 43%]
...............................................F....................F... [ 45%]
....F................................................................... [ 47%]
........................................................................ [ 49%]
........................................s........................s.ss.ss [ 52%]
......................................................................s. [ 54%]
......sss.ssssss.ss.ss.sssss.ss.ss...................................... [ 56%]
.................................s...s...ssss.ss......ss.....s.......... [ 58%]
....................s...........................s.........s.s.ss.s.s.s.s [ 61%]
s.s.sss..ss.ss.ss.s.s.s.s.ss.s........................x........x........ [ 63%]
.........s....................................s....................s.... [ 65%]
........................................................................ [ 68%]
........................................................................ [ 70%]
................................................................x....... [ 72%]
...............x...............x...............x...............x........ [ 74%]
...........x...................x......................x................. [ 77%]
...x...............x............s..s.s.s.s.s.s.s..s.s.s.s............... [ 79%]
..s..............ss..................................................... [ 81%]
..................................x................x.................... [ 83%]
........................................................................ [ 86%]
.......................................................................x [ 88%]
....................................s................................... [ 90%]
..........................................s............................. [ 93%]
....................................................FFFFFFFF............ [ 95%]
....................................................s................... [ 97%]
sssssssssssssssssssss............................................sssssss [ 99%]
s..s..                                                                   [100%]
=================================== FAILURES ===================================
________ CrawlSpiderTestCase.test_crawlspider_process_request_cb_kwargs ________
[gw2] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_process_request_cb_kwargs>

    @defer.inlineCallbacks
    def test_crawlspider_process_request_cb_kwargs(self):
        crawler = get_crawler(CrawlSpiderWithProcessRequestCallbackKeywordArguments)
        with LogCapture() as log:
            yield crawler.crawl(mockserver=self.mockserver)
    
>       self.assertIn("[parse] status 200 (foo: process_request)", str(log))

/build/source/tests/test_crawl.py:522: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_process_request_cb_kwargs>
containee = '[parse] status 200 (foo: process_request)'
container = "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',...me(2025, 7, 15, 9, 26, 39, 823789, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"
msg = None

    def assertIn(self, containee, container, msg=None):
        """
        Fail the test if C{containee} is not found in C{container}.
    
        @param containee: the value that should be in C{container}
        @param container: a sequence type, or in the case of a mapping type,
                          will follow semantics of 'if key in dict.keys()'
        @param msg: if msg is None, then the failure message will be
                    '%r not in %r' % (first, second)
        """
        if containee not in container:
>           raise self.failureException(msg or f"{containee!r} not in {container!r}")
E           twisted.trial.unittest.FailTest: '[parse] status 200 (foo: process_request)' not in "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',\n 'scrapy.downloadermiddlewares.httpauth.HttpAuthMiddleware',\n 'scrapy.downloadermiddlewares.downloadtimeout.DownloadTimeoutMiddleware',\n 'scrapy.downloadermiddlewares.defaultheaders.DefaultHeadersMiddleware',\n 'scrapy.downloadermiddlewares.useragent.UserAgentMiddleware',\n 'scrapy.downloadermiddlewares.retry.RetryMiddleware',\n 'scrapy.downloadermiddlewares.redirect.MetaRefreshMiddleware',\n 'scrapy.downloadermiddlewares.httpcompression.HttpCompressionMiddleware',\n 'scrapy.downloadermiddlewares.redirect.RedirectMiddleware',\n 'scrapy.downloadermiddlewares.cookies.CookiesMiddleware',\n 'scrapy.downloadermiddlewares.httpproxy.HttpProxyMiddleware',\n 'scrapy.downloadermiddlewares.stats.DownloaderStats']\nscrapy.middleware INFO\n  Enabled spider middlewares:\n['scrapy.spidermiddlewares.httperror.HttpErrorMiddleware',\n 'scrapy.spidermiddlewares.referer.RefererMiddleware',\n 'scrapy.spidermiddlewares.urllength.UrlLengthMiddleware',\n 'scrapy.spidermiddlewares.depth.DepthMiddleware']\nscrapy.middleware INFO\n  Enabled item pipelines:\n[]\nscrapy.core.engine INFO\n  Spider opened\nscrapy.extensions.logstats INFO\n  Crawled 0 pages (at 0 pages/min), scraped 0 items (at 0 items/min)\nscrapy.extensions.telnet INFO\n  Telnet console listening on 127.0.0.1:6023\nscrapy.core.engine DEBUG\n  Crawled (200) <POST http://127.0.0.1:39563/alpayload> (referer: None)\nscrapy.core.engine INFO\n  Closing spider (finished)\nscrapy.statscollectors INFO\n  Dumping Scrapy stats:\n{'downloader/request_bytes': 507,\n 'downloader/request_count': 1,\n 'downloader/request_method_count/POST': 1,\n 'downloader/response_bytes': 417,\n 'downloader/response_count': 1,\n 'downloader/response_status_count/200': 1,\n 'elapsed_time_seconds': 0.139198,\n 'finish_reason': 'finished',\n 'finish_time': datetime.datetime(2025, 7, 15, 9, 26, 39, 962987, tzinfo=datetime.timezone.utc),\n 'items_per_minute': None,\n 'memusage/max': 253952000,\n 'memusage/startup': 253952000,\n 'response_received_count': 1,\n 'responses_per_minute': None,\n 'scheduler/dequeued': 1,\n 'scheduler/dequeued/memory': 1,\n 'scheduler/enqueued': 1,\n 'scheduler/enqueued/memory': 1,\n 'start_time': datetime.datetime(2025, 7, 15, 9, 26, 39, 823789, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"

/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:509: FailTest
___________ CrawlSpiderTestCase.test_crawlspider_with_async_callback ___________
[gw2] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_with_async_callback>

    @defer.inlineCallbacks
    def test_crawlspider_with_async_callback(self):
        crawler = get_crawler(CrawlSpiderWithAsyncCallback)
        with LogCapture() as log:
            yield crawler.crawl(mockserver=self.mockserver)
    
>       self.assertIn("[parse_async] status 200 (foo: None)", str(log))

/build/source/tests/test_crawl.py:489: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_with_async_callback>
containee = '[parse_async] status 200 (foo: None)'
container = "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',...me(2025, 7, 15, 9, 26, 41, 608640, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"
msg = None

    def assertIn(self, containee, container, msg=None):
        """
        Fail the test if C{containee} is not found in C{container}.
    
        @param containee: the value that should be in C{container}
        @param container: a sequence type, or in the case of a mapping type,
                          will follow semantics of 'if key in dict.keys()'
        @param msg: if msg is None, then the failure message will be
                    '%r not in %r' % (first, second)
        """
        if containee not in container:
>           raise self.failureException(msg or f"{containee!r} not in {container!r}")
E           twisted.trial.unittest.FailTest: '[parse_async] status 200 (foo: None)' not in "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',\n 'scrapy.downloadermiddlewares.httpauth.HttpAuthMiddleware',\n 'scrapy.downloadermiddlewares.downloadtimeout.DownloadTimeoutMiddleware',\n 'scrapy.downloadermiddlewares.defaultheaders.DefaultHeadersMiddleware',\n 'scrapy.downloadermiddlewares.useragent.UserAgentMiddleware',\n 'scrapy.downloadermiddlewares.retry.RetryMiddleware',\n 'scrapy.downloadermiddlewares.redirect.MetaRefreshMiddleware',\n 'scrapy.downloadermiddlewares.httpcompression.HttpCompressionMiddleware',\n 'scrapy.downloadermiddlewares.redirect.RedirectMiddleware',\n 'scrapy.downloadermiddlewares.cookies.CookiesMiddleware',\n 'scrapy.downloadermiddlewares.httpproxy.HttpProxyMiddleware',\n 'scrapy.downloadermiddlewares.stats.DownloaderStats']\nscrapy.middleware INFO\n  Enabled spider middlewares:\n['scrapy.spidermiddlewares.httperror.HttpErrorMiddleware',\n 'scrapy.spidermiddlewares.referer.RefererMiddleware',\n 'scrapy.spidermiddlewares.urllength.UrlLengthMiddleware',\n 'scrapy.spidermiddlewares.depth.DepthMiddleware']\nscrapy.middleware INFO\n  Enabled item pipelines:\n[]\nscrapy.core.engine INFO\n  Spider opened\nscrapy.extensions.logstats INFO\n  Crawled 0 pages (at 0 pages/min), scraped 0 items (at 0 items/min)\nscrapy.extensions.telnet INFO\n  Telnet console listening on 127.0.0.1:6023\nscrapy.core.engine DEBUG\n  Crawled (200) <POST http://127.0.0.1:36833/alpayload> (referer: None)\nscrapy.core.engine INFO\n  Closing spider (finished)\nscrapy.statscollectors INFO\n  Dumping Scrapy stats:\n{'downloader/request_bytes': 507,\n 'downloader/request_count': 1,\n 'downloader/request_method_count/POST': 1,\n 'downloader/response_bytes': 417,\n 'downloader/response_count': 1,\n 'downloader/response_status_count/200': 1,\n 'elapsed_time_seconds': 0.134537,\n 'finish_reason': 'finished',\n 'finish_time': datetime.datetime(2025, 7, 15, 9, 26, 41, 743177, tzinfo=datetime.timezone.utc),\n 'items_per_minute': None,\n 'memusage/max': 253952000,\n 'memusage/startup': 253952000,\n 'response_received_count': 1,\n 'responses_per_minute': None,\n 'scheduler/dequeued': 1,\n 'scheduler/dequeued/memory': 1,\n 'scheduler/enqueued': 1,\n 'scheduler/enqueued/memory': 1,\n 'start_time': datetime.datetime(2025, 7, 15, 9, 26, 41, 608640, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"

/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:509: FailTest
______ CrawlSpiderTestCase.test_crawlspider_with_async_generator_callback ______
[gw2] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_with_async_generator_callback>

    @defer.inlineCallbacks
    def test_crawlspider_with_async_generator_callback(self):
        crawler = get_crawler(CrawlSpiderWithAsyncGeneratorCallback)
        with LogCapture() as log:
            yield crawler.crawl(mockserver=self.mockserver)
    
>       self.assertIn("[parse_async_gen] status 200 (foo: None)", str(log))

/build/source/tests/test_crawl.py:499: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_with_async_generator_callback>
containee = '[parse_async_gen] status 200 (foo: None)'
container = "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',...me(2025, 7, 15, 9, 26, 43, 273193, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"
msg = None

    def assertIn(self, containee, container, msg=None):
        """
        Fail the test if C{containee} is not found in C{container}.
    
        @param containee: the value that should be in C{container}
        @param container: a sequence type, or in the case of a mapping type,
                          will follow semantics of 'if key in dict.keys()'
        @param msg: if msg is None, then the failure message will be
                    '%r not in %r' % (first, second)
        """
        if containee not in container:
>           raise self.failureException(msg or f"{containee!r} not in {container!r}")
E           twisted.trial.unittest.FailTest: '[parse_async_gen] status 200 (foo: None)' not in "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',\n 'scrapy.downloadermiddlewares.httpauth.HttpAuthMiddleware',\n 'scrapy.downloadermiddlewares.downloadtimeout.DownloadTimeoutMiddleware',\n 'scrapy.downloadermiddlewares.defaultheaders.DefaultHeadersMiddleware',\n 'scrapy.downloadermiddlewares.useragent.UserAgentMiddleware',\n 'scrapy.downloadermiddlewares.retry.RetryMiddleware',\n 'scrapy.downloadermiddlewares.redirect.MetaRefreshMiddleware',\n 'scrapy.downloadermiddlewares.httpcompression.HttpCompressionMiddleware',\n 'scrapy.downloadermiddlewares.redirect.RedirectMiddleware',\n 'scrapy.downloadermiddlewares.cookies.CookiesMiddleware',\n 'scrapy.downloadermiddlewares.httpproxy.HttpProxyMiddleware',\n 'scrapy.downloadermiddlewares.stats.DownloaderStats']\nscrapy.middleware INFO\n  Enabled spider middlewares:\n['scrapy.spidermiddlewares.httperror.HttpErrorMiddleware',\n 'scrapy.spidermiddlewares.referer.RefererMiddleware',\n 'scrapy.spidermiddlewares.urllength.UrlLengthMiddleware',\n 'scrapy.spidermiddlewares.depth.DepthMiddleware']\nscrapy.middleware INFO\n  Enabled item pipelines:\n[]\nscrapy.core.engine INFO\n  Spider opened\nscrapy.extensions.logstats INFO\n  Crawled 0 pages (at 0 pages/min), scraped 0 items (at 0 items/min)\nscrapy.extensions.telnet INFO\n  Telnet console listening on 127.0.0.1:6023\nscrapy.core.engine DEBUG\n  Crawled (200) <POST http://127.0.0.1:37917/alpayload> (referer: None)\nscrapy.core.engine INFO\n  Closing spider (finished)\nscrapy.statscollectors INFO\n  Dumping Scrapy stats:\n{'downloader/request_bytes': 507,\n 'downloader/request_count': 1,\n 'downloader/request_method_count/POST': 1,\n 'downloader/response_bytes': 417,\n 'downloader/response_count': 1,\n 'downloader/response_status_count/200': 1,\n 'elapsed_time_seconds': 0.124644,\n 'finish_reason': 'finished',\n 'finish_time': datetime.datetime(2025, 7, 15, 9, 26, 43, 397837, tzinfo=datetime.timezone.utc),\n 'items_per_minute': None,\n 'memusage/max': 253952000,\n 'memusage/startup': 253952000,\n 'response_received_count': 1,\n 'responses_per_minute': None,\n 'scheduler/dequeued': 1,\n 'scheduler/dequeued/memory': 1,\n 'scheduler/enqueued': 1,\n 'scheduler/enqueued/memory': 1,\n 'start_time': datetime.datetime(2025, 7, 15, 9, 26, 43, 273193, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"

/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:509: FailTest
______________ CrawlSpiderTestCase.test_crawlspider_with_errback _______________
[gw2] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_with_errback>

    @defer.inlineCallbacks
    def test_crawlspider_with_errback(self):
        crawler = get_crawler(CrawlSpiderWithErrback)
        with LogCapture() as log:
            yield crawler.crawl(mockserver=self.mockserver)
    
>       self.assertIn("[parse] status 200 (foo: None)", str(log))

/build/source/tests/test_crawl.py:509: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_with_errback>
containee = '[parse] status 200 (foo: None)'
container = "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',...me(2025, 7, 15, 9, 26, 44, 655021, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"
msg = None

    def assertIn(self, containee, container, msg=None):
        """
        Fail the test if C{containee} is not found in C{container}.
    
        @param containee: the value that should be in C{container}
        @param container: a sequence type, or in the case of a mapping type,
                          will follow semantics of 'if key in dict.keys()'
        @param msg: if msg is None, then the failure message will be
                    '%r not in %r' % (first, second)
        """
        if containee not in container:
>           raise self.failureException(msg or f"{containee!r} not in {container!r}")
E           twisted.trial.unittest.FailTest: '[parse] status 200 (foo: None)' not in "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',\n 'scrapy.downloadermiddlewares.httpauth.HttpAuthMiddleware',\n 'scrapy.downloadermiddlewares.downloadtimeout.DownloadTimeoutMiddleware',\n 'scrapy.downloadermiddlewares.defaultheaders.DefaultHeadersMiddleware',\n 'scrapy.downloadermiddlewares.useragent.UserAgentMiddleware',\n 'scrapy.downloadermiddlewares.retry.RetryMiddleware',\n 'scrapy.downloadermiddlewares.redirect.MetaRefreshMiddleware',\n 'scrapy.downloadermiddlewares.httpcompression.HttpCompressionMiddleware',\n 'scrapy.downloadermiddlewares.redirect.RedirectMiddleware',\n 'scrapy.downloadermiddlewares.cookies.CookiesMiddleware',\n 'scrapy.downloadermiddlewares.httpproxy.HttpProxyMiddleware',\n 'scrapy.downloadermiddlewares.stats.DownloaderStats']\nscrapy.middleware INFO\n  Enabled spider middlewares:\n['scrapy.spidermiddlewares.httperror.HttpErrorMiddleware',\n 'scrapy.spidermiddlewares.referer.RefererMiddleware',\n 'scrapy.spidermiddlewares.urllength.UrlLengthMiddleware',\n 'scrapy.spidermiddlewares.depth.DepthMiddleware']\nscrapy.middleware INFO\n  Enabled item pipelines:\n[]\nscrapy.core.engine INFO\n  Spider opened\nscrapy.extensions.logstats INFO\n  Crawled 0 pages (at 0 pages/min), scraped 0 items (at 0 items/min)\nscrapy.extensions.telnet INFO\n  Telnet console listening on 127.0.0.1:6023\nscrapy.core.engine DEBUG\n  Crawled (200) <POST http://127.0.0.1:43945/alpayload> (referer: None)\nscrapy.core.engine INFO\n  Closing spider (finished)\nscrapy.statscollectors INFO\n  Dumping Scrapy stats:\n{'downloader/request_bytes': 741,\n 'downloader/request_count': 1,\n 'downloader/request_method_count/POST': 1,\n 'downloader/response_bytes': 651,\n 'downloader/response_count': 1,\n 'downloader/response_status_count/200': 1,\n 'elapsed_time_seconds': 0.122423,\n 'finish_reason': 'finished',\n 'finish_time': datetime.datetime(2025, 7, 15, 9, 26, 44, 777444, tzinfo=datetime.timezone.utc),\n 'items_per_minute': None,\n 'memusage/max': 253952000,\n 'memusage/startup': 253952000,\n 'response_received_count': 1,\n 'responses_per_minute': None,\n 'scheduler/dequeued': 1,\n 'scheduler/dequeued/memory': 1,\n 'scheduler/enqueued': 1,\n 'scheduler/enqueued/memory': 1,\n 'start_time': datetime.datetime(2025, 7, 15, 9, 26, 44, 655021, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"

/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:509: FailTest
_______________ CrawlSpiderTestCase.test_crawlspider_with_parse ________________
[gw2] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_with_parse>

    @defer.inlineCallbacks
    def test_crawlspider_with_parse(self):
        crawler = get_crawler(CrawlSpiderWithParseMethod)
        with LogCapture() as log:
            yield crawler.crawl(mockserver=self.mockserver)
    
>       self.assertIn("[parse] status 200 (foo: None)", str(log))

/build/source/tests/test_crawl.py:479: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tests.test_crawl.CrawlSpiderTestCase testMethod=test_crawlspider_with_parse>
containee = '[parse] status 200 (foo: None)'
container = "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',...ime(2025, 7, 15, 9, 26, 46, 73748, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"
msg = None

    def assertIn(self, containee, container, msg=None):
        """
        Fail the test if C{containee} is not found in C{container}.
    
        @param containee: the value that should be in C{container}
        @param container: a sequence type, or in the case of a mapping type,
                          will follow semantics of 'if key in dict.keys()'
        @param msg: if msg is None, then the failure message will be
                    '%r not in %r' % (first, second)
        """
        if containee not in container:
>           raise self.failureException(msg or f"{containee!r} not in {container!r}")
E           twisted.trial.unittest.FailTest: '[parse] status 200 (foo: None)' not in "scrapy.middleware INFO\n  Enabled downloader middlewares:\n['scrapy.downloadermiddlewares.offsite.OffsiteMiddleware',\n 'scrapy.downloadermiddlewares.httpauth.HttpAuthMiddleware',\n 'scrapy.downloadermiddlewares.downloadtimeout.DownloadTimeoutMiddleware',\n 'scrapy.downloadermiddlewares.defaultheaders.DefaultHeadersMiddleware',\n 'scrapy.downloadermiddlewares.useragent.UserAgentMiddleware',\n 'scrapy.downloadermiddlewares.retry.RetryMiddleware',\n 'scrapy.downloadermiddlewares.redirect.MetaRefreshMiddleware',\n 'scrapy.downloadermiddlewares.httpcompression.HttpCompressionMiddleware',\n 'scrapy.downloadermiddlewares.redirect.RedirectMiddleware',\n 'scrapy.downloadermiddlewares.cookies.CookiesMiddleware',\n 'scrapy.downloadermiddlewares.httpproxy.HttpProxyMiddleware',\n 'scrapy.downloadermiddlewares.stats.DownloaderStats']\nscrapy.middleware INFO\n  Enabled spider middlewares:\n['scrapy.spidermiddlewares.httperror.HttpErrorMiddleware',\n 'scrapy.spidermiddlewares.referer.RefererMiddleware',\n 'scrapy.spidermiddlewares.urllength.UrlLengthMiddleware',\n 'scrapy.spidermiddlewares.depth.DepthMiddleware']\nscrapy.middleware INFO\n  Enabled item pipelines:\n[]\nscrapy.core.engine INFO\n  Spider opened\nscrapy.extensions.logstats INFO\n  Crawled 0 pages (at 0 pages/min), scraped 0 items (at 0 items/min)\nscrapy.extensions.telnet INFO\n  Telnet console listening on 127.0.0.1:6024\nscrapy.core.engine DEBUG\n  Crawled (200) <POST http://127.0.0.1:39431/alpayload> (referer: None)\nscrapy.core.engine INFO\n  Closing spider (finished)\nscrapy.statscollectors INFO\n  Dumping Scrapy stats:\n{'downloader/request_bytes': 507,\n 'downloader/request_count': 1,\n 'downloader/request_method_count/POST': 1,\n 'downloader/response_bytes': 417,\n 'downloader/response_count': 1,\n 'downloader/response_status_count/200': 1,\n 'elapsed_time_seconds': 0.113316,\n 'finish_reason': 'finished',\n 'finish_time': datetime.datetime(2025, 7, 15, 9, 26, 46, 187064, tzinfo=datetime.timezone.utc),\n 'items_per_minute': None,\n 'memusage/max': 253952000,\n 'memusage/startup': 253952000,\n 'response_received_count': 1,\n 'responses_per_minute': None,\n 'scheduler/dequeued': 1,\n 'scheduler/dequeued/memory': 1,\n 'scheduler/enqueued': 1,\n 'scheduler/enqueued/memory': 1,\n 'start_time': datetime.datetime(2025, 7, 15, 9, 26, 46, 73748, tzinfo=datetime.timezone.utc)}\nscrapy.core.engine INFO\n  Spider closed (finished)"

/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:509: FailTest
________________ CrawlerProcessSubprocess.test_shutdown_forced _________________
[gw2] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_crawler.CrawlerProcessSubprocess testMethod=test_shutdown_forced>

    @inlineCallbacks
    def test_shutdown_forced(self):
        from twisted.internet import reactor
    
        sig = signal.SIGINT if sys.platform != "win32" else signal.SIGBREAK
        args = self.get_script_args("sleeping.py", "-a", "sleep=10")
        p = PopenSpawn(args, timeout=5)
        p.expect_exact("Spider opened")
        p.expect_exact("Crawled (200)")
        p.kill(sig)
        p.expect_exact("shutting down gracefully")
        # sending the second signal too fast often causes problems
        d = Deferred()
        reactor.callLater(0.1, d.callback, None)
        yield d
        p.kill(sig)
>       p.expect_exact("forcing unclean shutdown")

/build/source/tests/test_crawler.py:905: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/gvmw57lc866p7lrlfpxywzd5dbf2hvz1-python3.13-pexpect-4.9.0/lib/python3.13/site-packages/pexpect/spawnbase.py:432: in expect_exact
    return exp.expect_loop(timeout)
/nix/store/gvmw57lc866p7lrlfpxywzd5dbf2hvz1-python3.13-pexpect-4.9.0/lib/python3.13/site-packages/pexpect/expect.py:179: in expect_loop
    return self.eof(e)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <pexpect.expect.Expecter object at 0x7fffdf265f30>
err = EOF('End Of File (EOF).')

    def eof(self, err=None):
        spawn = self.spawn
    
        spawn.before = spawn._before.getvalue()
        spawn._buffer = spawn.buffer_type()
        spawn._before = spawn.buffer_type()
        spawn.after = EOF
        index = self.searcher.eof_index
        if index >= 0:
            spawn.match = EOF
            spawn.match_index = index
            return index
        else:
            spawn.match = None
            spawn.match_index = None
            msg = str(spawn)
            msg += '\nsearcher: %s' % self.searcher
            if err is not None:
                msg = str(err) + '\n' + msg
    
            exc = EOF(msg)
            exc.__cause__ = None # in Python 3.x we can use "raise exc from None"
>           raise exc
E           pexpect.exceptions.EOF: End Of File (EOF).
E           <pexpect.popen_spawn.PopenSpawn object at 0x7fffdfb856a0>
E           searcher: searcher_string:
E               0: b'forcing unclean shutdown'

/nix/store/gvmw57lc866p7lrlfpxywzd5dbf2hvz1-python3.13-pexpect-4.9.0/lib/python3.13/site-packages/pexpect/expect.py:122: EOF
_________ LxmlLinkExtractorTestCase.test_base_url_with_restrict_xpaths _________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_linkextractors.LxmlLinkExtractorTestCase testMethod=test_base_url_with_restrict_xpaths>

    def test_base_url_with_restrict_xpaths(self):
        html = b"""<html><head><title>Page title<title><base href="http://otherdomain.com/base/" />
        <body><p><a href="item/12.html">Item 12</a></p>
        </body></html>"""
        response = HtmlResponse("http://example.org/somepage/index.html", body=html)
        lx = self.extractor_cls(restrict_xpaths="//p")
>       self.assertEqual(
            lx.extract_links(response),
            [Link(url="http://otherdomain.com/base/item/12.html", text="Item 12")],
        )
E       AssertionError: Lists differ: [] != [Link(url='http://otherdomain.com/base/ite[52 chars]lse)]
E       
E       Second list contains 1 additional elements.
E       First extra element 0:
E       Link(url='http://otherdomain.com/base/item/12.html', text='Item 12', fragment='', nofollow=False)
E       
E       - []
E       + [Link(url='http://otherdomain.com/base/item/12.html', text='Item 12', fragment='', nofollow=False)]

/build/source/tests/test_linkextractors.py:453: AssertionError
___________________ LxmlLinkExtractorTestCase.test_nofollow ____________________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_linkextractors.LxmlLinkExtractorTestCase testMethod=test_nofollow>

    def test_nofollow(self):
        """Test the extractor's behaviour for links with rel='nofollow'"""
    
        html = b"""<html><head><title>Page title<title>
        <body>
        <div class='links'>
        <p><a href="/about.html">About us</a></p>
        </div>
        <div>
        <p><a href="/follow.html">Follow this link</a></p>
        </div>
        <div>
        <p><a href="/nofollow.html" rel="nofollow">Dont follow this one</a></p>
        </div>
        <div>
        <p><a href="/nofollow2.html" rel="blah">Choose to follow or not</a></p>
        </div>
        <div>
        <p><a href="http://google.com/something" rel="external nofollow">External link not to follow</a></p>
        </div>
        </body></html>"""
        response = HtmlResponse("http://example.org/somepage/index.html", body=html)
    
        lx = self.extractor_cls()
>       self.assertEqual(
            lx.extract_links(response),
            [
                Link(url="http://example.org/about.html", text="About us"),
                Link(url="http://example.org/follow.html", text="Follow this link"),
                Link(
                    url="http://example.org/nofollow.html",
                    text="Dont follow this one",
                    nofollow=True,
                ),
                Link(
                    url="http://example.org/nofollow2.html",
                    text="Choose to follow or not",
                ),
                Link(
                    url="http://google.com/something",
                    text="External link not to follow",
                    nofollow=True,
                ),
            ],
        )
E       AssertionError: Lists differ: [] != [Link(url='http://example.org/about.html',[456 chars]rue)]
E       
E       Second list contains 5 additional elements.
E       First extra element 0:
E       Link(url='http://example.org/about.html', text='About us', fragment='', nofollow=False)
E       
E       - []
E       + [Link(url='http://example.org/about.html', text='About us', fragment='', nofollow=False),
E       +  Link(url='http://example.org/follow.html', text='Follow this link', fragment='', nofollow=False),
E       +  Link(url='http://example.org/nofollow.html', text='Dont follow this one', fragment='', nofollow=True),
E       +  Link(url='http://example.org/nofollow2.html', text='Choose to follow or not', fragment='', nofollow=False),
E       +  Link(url='http://google.com/something', text='External link not to follow', fragment='', nofollow=True)]

/build/source/tests/test_linkextractors.py:213: AssertionError
___________ LxmlLinkExtractorTestCase.test_restrict_xpaths_encoding ____________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_linkextractors.LxmlLinkExtractorTestCase testMethod=test_restrict_xpaths_encoding>

    def test_restrict_xpaths_encoding(self):
        """Test restrict_xpaths with encodings"""
        html = b"""<html><head><title>Page title<title>
        <body><p><a href="item/12.html">Item 12</a></p>
        <div class='links'>
        <p><a href="/about.html">About us\xa3</a></p>
        </div>
        <div>
        <p><a href="/nofollow.html">This shouldn't be followed</a></p>
        </div>
        </body></html>"""
        response = HtmlResponse(
            "http://example.org/somepage/index.html",
            body=html,
            encoding="windows-1252",
        )
    
        lx = self.extractor_cls(restrict_xpaths="//div[@class='links']")
>       self.assertEqual(
            lx.extract_links(response),
            [Link(url="http://example.org/about.html", text="About us\xa3")],
        )
E       AssertionError: Lists differ: [] != [Link(url='http://example.org/about.html',[43 chars]lse)]
E       
E       Second list contains 1 additional elements.
E       First extra element 0:
E       Link(url='http://example.org/about.html', text='About us£', fragment='', nofollow=False)
E       
E       - []
E       + [Link(url='http://example.org/about.html', text='About us£', fragment='', nofollow=False)]

/build/source/tests/test_linkextractors.py:294: AssertionError
______________________ CrawlSpiderTest.test_process_links ______________________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_spider.CrawlSpiderTest testMethod=test_process_links>

    def test_process_links(self):
        response = HtmlResponse(
            "http://example.org/somepage/index.html", body=self.test_body
        )
    
        class _CrawlSpider(self.spider_class):
            name = "test"
            allowed_domains = ["example.org"]
            rules = (Rule(LinkExtractor(), process_links="dummy_process_links"),)
    
            def dummy_process_links(self, links):
                return links
    
        spider = _CrawlSpider()
        output = list(spider._requests_to_follow(response))
>       self.assertEqual(len(output), 3)

/build/source/tests/test_spider.py:272: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:444: in assertEqual
    super().assertEqual(first, second, msg)
E   twisted.trial.unittest.FailTest: 0 != 3
__________________ CrawlSpiderTest.test_process_links_filter ___________________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_spider.CrawlSpiderTest testMethod=test_process_links_filter>

    def test_process_links_filter(self):
        response = HtmlResponse(
            "http://example.org/somepage/index.html", body=self.test_body
        )
    
        class _CrawlSpider(self.spider_class):
            import re
    
            name = "test"
            allowed_domains = ["example.org"]
            rules = (Rule(LinkExtractor(), process_links="filter_process_links"),)
            _test_regex = re.compile("nofollow")
    
            def filter_process_links(self, links):
                return [link for link in links if not self._test_regex.search(link.url)]
    
        spider = _CrawlSpider()
        output = list(spider._requests_to_follow(response))
>       self.assertEqual(len(output), 2)

/build/source/tests/test_spider.py:301: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:444: in assertEqual
    super().assertEqual(first, second, msg)
E   twisted.trial.unittest.FailTest: 0 != 2
_________________ CrawlSpiderTest.test_process_links_generator _________________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_spider.CrawlSpiderTest testMethod=test_process_links_generator>

    def test_process_links_generator(self):
        response = HtmlResponse(
            "http://example.org/somepage/index.html", body=self.test_body
        )
    
        class _CrawlSpider(self.spider_class):
            name = "test"
            allowed_domains = ["example.org"]
            rules = (Rule(LinkExtractor(), process_links="dummy_process_links"),)
    
            def dummy_process_links(self, links):
                yield from links
    
        spider = _CrawlSpider()
        output = list(spider._requests_to_follow(response))
>       self.assertEqual(len(output), 3)

/build/source/tests/test_spider.py:326: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:444: in assertEqual
    super().assertEqual(first, second, msg)
E   twisted.trial.unittest.FailTest: 0 != 3
_____________________ CrawlSpiderTest.test_process_request _____________________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_spider.CrawlSpiderTest testMethod=test_process_request>

    def test_process_request(self):
        response = HtmlResponse(
            "http://example.org/somepage/index.html", body=self.test_body
        )
    
        def process_request_change_domain(request, response):
            return request.replace(url=request.url.replace(".org", ".com"))
    
        class _CrawlSpider(self.spider_class):
            name = "test"
            allowed_domains = ["example.org"]
            rules = (
                Rule(LinkExtractor(), process_request=process_request_change_domain),
            )
    
        spider = _CrawlSpider()
        output = list(spider._requests_to_follow(response))
>       self.assertEqual(len(output), 3)

/build/source/tests/test_spider.py:354: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:444: in assertEqual
    super().assertEqual(first, second, msg)
E   twisted.trial.unittest.FailTest: 0 != 3
_____________ CrawlSpiderTest.test_process_request_instance_method _____________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_spider.CrawlSpiderTest testMethod=test_process_request_instance_method>

    def test_process_request_instance_method(self):
        response = HtmlResponse(
            "http://example.org/somepage/index.html", body=self.test_body
        )
    
        class _CrawlSpider(self.spider_class):
            name = "test"
            allowed_domains = ["example.org"]
            rules = (Rule(LinkExtractor(), process_request="process_request_upper"),)
    
            def process_request_upper(self, request, response):
                return request.replace(url=request.url.upper())
    
        spider = _CrawlSpider()
        output = list(spider._requests_to_follow(response))
>       self.assertEqual(len(output), 3)

/build/source/tests/test_spider.py:415: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:444: in assertEqual
    super().assertEqual(first, second, msg)
E   twisted.trial.unittest.FailTest: 0 != 3
______ CrawlSpiderTest.test_process_request_instance_method_with_response ______
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_spider.CrawlSpiderTest testMethod=test_process_request_instance_method_with_response>

    def test_process_request_instance_method_with_response(self):
        response = HtmlResponse(
            "http://example.org/somepage/index.html", body=self.test_body
        )
    
        class _CrawlSpider(self.spider_class):
            name = "test"
            allowed_domains = ["example.org"]
            rules = (
                Rule(
                    LinkExtractor(),
                    process_request="process_request_meta_response_class",
                ),
            )
    
            def process_request_meta_response_class(self, request, response):
                request.meta["response_class"] = response.__class__.__name__
                return request
    
        spider = _CrawlSpider()
        output = list(spider._requests_to_follow(response))
>       self.assertEqual(len(output), 3)

/build/source/tests/test_spider.py:447: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:444: in assertEqual
    super().assertEqual(first, second, msg)
E   twisted.trial.unittest.FailTest: 0 != 3
______________ CrawlSpiderTest.test_process_request_with_response ______________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_spider.CrawlSpiderTest testMethod=test_process_request_with_response>

    def test_process_request_with_response(self):
        response = HtmlResponse(
            "http://example.org/somepage/index.html", body=self.test_body
        )
    
        def process_request_meta_response_class(request, response):
            request.meta["response_class"] = response.__class__.__name__
            return request
    
        class _CrawlSpider(self.spider_class):
            name = "test"
            allowed_domains = ["example.org"]
            rules = (
                Rule(
                    LinkExtractor(), process_request=process_request_meta_response_class
                ),
            )
    
        spider = _CrawlSpider()
        output = list(spider._requests_to_follow(response))
>       self.assertEqual(len(output), 3)

/build/source/tests/test_spider.py:385: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:444: in assertEqual
    super().assertEqual(first, second, msg)
E   twisted.trial.unittest.FailTest: 0 != 3
_______________ CrawlSpiderTest.test_rule_without_link_extractor _______________
[gw1] linux -- Python 3.13.5 /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13

self = <tests.test_spider.CrawlSpiderTest testMethod=test_rule_without_link_extractor>

    def test_rule_without_link_extractor(self):
        response = HtmlResponse(
            "http://example.org/somepage/index.html", body=self.test_body
        )
    
        class _CrawlSpider(self.spider_class):
            name = "test"
            allowed_domains = ["example.org"]
            rules = (Rule(),)
    
        spider = _CrawlSpider()
        output = list(spider._requests_to_follow(response))
>       self.assertEqual(len(output), 3)

/build/source/tests/test_spider.py:246: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/trial/_synctest.py:444: in assertEqual
    super().assertEqual(first, second, msg)
E   twisted.trial.unittest.FailTest: 0 != 3
=============================== warnings summary ===============================
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:35
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:35
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:35
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:35
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:35: DeprecationWarning: twisted.web.resource._UnsafeNoResource.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.notFound instead, which properly escapes HTML. instead
    dangerousPathError = resource._UnsafeNoResource("Invalid request URL.")

../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:264
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:264
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:264
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:264
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:264: DeprecationWarning: twisted.web.resource._UnsafeNoResource.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.notFound instead, which properly escapes HTML. instead
    childNotFound = resource._UnsafeNoResource("File not found.")

../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:265
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:265
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:265
../../nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:265
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/static.py:265: DeprecationWarning: twisted.web.resource._UnsafeForbiddenResource.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.forbidden instead, which properly escapes HTML. instead
    forbidden = resource._UnsafeForbiddenResource()

scrapy/core/downloader/webclient.py:10
scrapy/core/downloader/webclient.py:10
scrapy/core/downloader/webclient.py:10
scrapy/core/downloader/webclient.py:10
  /build/source/scrapy/core/downloader/webclient.py:10: DeprecationWarning: twisted.web.http.HTTPClient was deprecated in Twisted 24.7.0: Use twisted.web.client.Agent instead.
    from twisted.web.http import HTTPClient

scrapy/spidermiddlewares/offsite.py:19
scrapy/spidermiddlewares/offsite.py:19
scrapy/spidermiddlewares/offsite.py:19
scrapy/spidermiddlewares/offsite.py:19
  /build/source/scrapy/spidermiddlewares/offsite.py:19: ScrapyDeprecationWarning: The scrapy.spidermiddlewares.offsite module is deprecated, use scrapy.downloadermiddlewares.offsite instead.
    warnings.warn(

tests/test_downloader_handlers.py: 149 warnings
tests/test_downloader_handlers_http2.py: 32 warnings
tests/test_crawl.py: 2 warnings
tests/test_webclient.py: 4 warnings
  /build/source/scrapy/core/downloader/contextfactory.py:123: DeprecationWarning: Passing method to twisted.internet.ssl.CertificateOptions was deprecated in Twisted 17.1.0. Please use a combination of insecurelyLowerMinimumTo, raiseMinimumTo, and lowerMaximumSecurityTo instead, as Twisted will correctly configure the method.
    return CertificateOptions(

tests/test_downloader_handlers.py: 149 warnings
tests/test_downloader_handlers_http2.py: 32 warnings
tests/test_crawl.py: 2 warnings
tests/test_webclient.py: 4 warnings
  /build/source/scrapy/core/downloader/contextfactory.py:134: DeprecationWarning: Attempting to mutate a Context after a Connection was created. In the future, this will raise an exception
    ctx.set_options(0x4)  # OP_LEGACY_SERVER_CONNECT

tests/test_downloader_handlers.py: 121 warnings
tests/test_downloader_handlers_http2.py: 32 warnings
tests/test_crawl.py: 2 warnings
tests/test_mail.py: 1 warning
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/internet/_sslverify.py:1129: DeprecationWarning: Attempting to mutate a Context after a Connection was created. In the future, this will raise an exception
    ctx.set_info_callback(_tolerateErrors(self._identityVerifyingInfoCallback))

tests/test_downloader_handlers.py: 130 warnings
tests/test_downloader_handlers_http2.py: 30 warnings
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/internet/_sslverify.py:2019: DeprecationWarning: Attempting to mutate a Context after a Connection was created. In the future, this will raise an exception
    context.set_alpn_select_callback(protoSelectCallback)

tests/test_downloader_handlers.py: 130 warnings
tests/test_downloader_handlers_http2.py: 30 warnings
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/internet/_sslverify.py:2020: DeprecationWarning: Attempting to mutate a Context after a Connection was created. In the future, this will raise an exception
    context.set_alpn_protos(acceptableProtocols)

tests/test_downloader_handlers.py::Https11WrongHostnameTestCase::test_response_header_content_length
tests/test_downloader_handlers.py::Https11InvalidDNSId::test_response_header_content_length
tests/test_downloader_handlers.py::Https11InvalidDNSPattern::test_response_header_content_length
tests/test_downloader_handlers_http2.py::Https11TestCase::test_response_header_content_length
tests/test_downloader_handlers.py::HttpTestCase::test_response_header_content_length
tests/test_downloader_handlers.py::Http10TestCase::test_response_header_content_length
tests/test_downloader_handlers.py::Https10TestCase::test_response_header_content_length
tests/test_downloader_handlers.py::Http11TestCase::test_response_header_content_length
tests/test_downloader_handlers.py::Https11TestCase::test_response_header_content_length
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/server.py:328: DeprecationWarning: twisted.web.resource._UnsafeErrorPage.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.errorPage instead, which properly escapes HTML. instead
    epage = resource._UnsafeErrorPage(

tests/test_command_fetch.py: 4 warnings
tests/test_command_parse.py: 21 warnings
tests/test_command_shell.py: 17 warnings
tests/test_command_version.py: 2 warnings
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/internet/process.py:409: DeprecationWarning: This process (pid=785) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_command_parse.py: 19 warnings
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/resource.py:190: DeprecationWarning: twisted.web.resource._UnsafeNoResource.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.notFound instead, which properly escapes HTML. instead
    return _UnsafeNoResource()

tests/test_command_shell.py::ShellTest::test_request_replace
  /nix/store/iy30si9gf9vzaarpcyngjd37k7g6836f-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/web/server.py:323: DeprecationWarning: twisted.web.resource._UnsafeErrorPage.__init__ was deprecated in Twisted 22.10.0; please use Use twisted.web.pages.errorPage instead, which properly escapes HTML. instead
    epage = resource._UnsafeErrorPage(

tests/test_contracts.py::ContractsManagerTest::test_returns_async
  /build/source/scrapy/contracts/__init__.py:187: RuntimeWarning: coroutine 'TestSpider.returns_request_async' was never awaited
    results.addError(case, sys.exc_info())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_process_request_cb_kwargs - twisted.trial.unittest.FailTest: '[parse] status 200 (foo: process_request)...
FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_async_callback - twisted.trial.unittest.FailTest: '[parse_async] status 200 (foo: None)' not...
FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_async_generator_callback - twisted.trial.unittest.FailTest: '[parse_async_gen] status 200 (foo: None)'...
FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_errback - twisted.trial.unittest.FailTest: '[parse] status 200 (foo: None)' not in "s...
FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_parse - twisted.trial.unittest.FailTest: '[parse] status 200 (foo: None)' not in "s...
FAILED tests/test_crawler.py::CrawlerProcessSubprocess::test_shutdown_forced - pexpect.exceptions.EOF: End Of File (EOF).
FAILED tests/test_linkextractors.py::LxmlLinkExtractorTestCase::test_base_url_with_restrict_xpaths - AssertionError: Lists differ: [] != [Link(url='http://otherdomain.com/base/...
FAILED tests/test_linkextractors.py::LxmlLinkExtractorTestCase::test_nofollow - AssertionError: Lists differ: [] != [Link(url='http://example.org/about.htm...
FAILED tests/test_linkextractors.py::LxmlLinkExtractorTestCase::test_restrict_xpaths_encoding - AssertionError: Lists differ: [] != [Link(url='http://example.org/about.htm...
FAILED tests/test_spider.py::CrawlSpiderTest::test_process_links - twisted.trial.unittest.FailTest: 0 != 3
FAILED tests/test_spider.py::CrawlSpiderTest::test_process_links_filter - twisted.trial.unittest.FailTest: 0 != 2
FAILED tests/test_spider.py::CrawlSpiderTest::test_process_links_generator - twisted.trial.unittest.FailTest: 0 != 3
FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request - twisted.trial.unittest.FailTest: 0 != 3
FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_instance_method - twisted.trial.unittest.FailTest: 0 != 3
FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_instance_method_with_response - twisted.trial.unittest.FailTest: 0 != 3
FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_with_response - twisted.trial.unittest.FailTest: 0 != 3
FAILED tests/test_spider.py::CrawlSpiderTest::test_rule_without_link_extractor - twisted.trial.unittest.FailTest: 0 != 3
= 17 failed, 2830 passed, 311 skipped, 16 xfailed, 944 warnings in 331.81s (0:05:31) =
error: builder for '/nix/store/l406i7dh34xhzdz82krblzvw9pd8cwai-python3.13-scrapy-2.12.0.drv' failed with exit code 1;
       last 25 log lines:
       >
       > tests/test_contracts.py::ContractsManagerTest::test_returns_async
       >   /build/source/scrapy/contracts/__init__.py:187: RuntimeWarning: coroutine 'TestSpider.returns_request_async' was never awaited
       >     results.addError(case, sys.exc_info())
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_process_request_cb_kwargs - twisted.trial.unittest.FailTest: '[parse] status 200 (foo: process_request)...
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_async_callback - twisted.trial.unittest.FailTest: '[parse_async] status 200 (foo: None)' not...
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_async_generator_callback - twisted.trial.unittest.FailTest: '[parse_async_gen] status 200 (foo: None)'...
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_errback - twisted.trial.unittest.FailTest: '[parse] status 200 (foo: None)' not in "s...
       > FAILED tests/test_crawl.py::CrawlSpiderTestCase::test_crawlspider_with_parse - twisted.trial.unittest.FailTest: '[parse] status 200 (foo: None)' not in "s...
       > FAILED tests/test_crawler.py::CrawlerProcessSubprocess::test_shutdown_forced - pexpect.exceptions.EOF: End Of File (EOF).
       > FAILED tests/test_linkextractors.py::LxmlLinkExtractorTestCase::test_base_url_with_restrict_xpaths - AssertionError: Lists differ: [] != [Link(url='http://otherdomain.com/base/...
       > FAILED tests/test_linkextractors.py::LxmlLinkExtractorTestCase::test_nofollow - AssertionError: Lists differ: [] != [Link(url='http://example.org/about.htm...
       > FAILED tests/test_linkextractors.py::LxmlLinkExtractorTestCase::test_restrict_xpaths_encoding - AssertionError: Lists differ: [] != [Link(url='http://example.org/about.htm...
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_links - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_links_filter - twisted.trial.unittest.FailTest: 0 != 2
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_links_generator - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_instance_method - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_instance_method_with_response - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_process_request_with_response - twisted.trial.unittest.FailTest: 0 != 3
       > FAILED tests/test_spider.py::CrawlSpiderTest::test_rule_without_link_extractor - twisted.trial.unittest.FailTest: 0 != 3
       > = 17 failed, 2830 passed, 311 skipped, 16 xfailed, 944 warnings in 331.81s (0:05:31) =
       For full logs, run:
         nix log /nix/store/l406i7dh34xhzdz82krblzvw9pd8cwai-python3.13-scrapy-2.12.0.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers

@vinnymeller
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425363
